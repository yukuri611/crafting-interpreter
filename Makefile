# Javaコンパイラ
JC = javac
# JavaVM (実行)
JVM = java

# ソースディレクトリ
SRC_DIR = jlox
# ビルド（.classファイル）の出力先
BIN_DIR = bin

# メインクラス (パッケージ名 + クラス名)
MAIN_CLASS = jlox.com.craftinginterpreters.lox.Lox

# $(shell ...) はシェルコマンドを実行する関数
# findコマンドで src 以下の .java ファイルをすべて探す
SRCS = $(shell find $(SRC_DIR) -name *.java)

# デフォルトターゲット (make とだけ打った時に実行)
all: compile

# コンパイル
compile:
	# -p オプション: 途中のディレクトリが無くても作成する
	mkdir -p $(BIN_DIR)
	# -d $(BIN_DIR): .classファイルの出力先を指定
	# -sourcepath $(SRC_DIR): .javaファイルの検索パスを指定
	$(JC) -d $(BIN_DIR) -sourcepath $(SRC_DIR) $(SRCS)

# 実行
run: compile
	# -cp $(BIN_DIR): クラスパス（.classファイルを探す場所）を指定
	$(JVM) -cp $(BIN_DIR) $(MAIN_CLASS)

# お掃除
clean:
	# -rf: ディレクトリごと強制的に削除
	rm -rf $(BIN_DIR)

# .PHONY: 実際のファイル名ではなく、タスク名であることを示す
.PHONY: all compile run clean
