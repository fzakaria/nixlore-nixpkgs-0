From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] vimPlugins.nvim-treesitter: update grammars
Date: Wed, 14 Oct 2026 18:51:55 +0000
Message-ID: <574097.patch.5eed69975994@nixpkgs.nixlore.dev>
In-Reply-To: <574097@nixpkgs.nixlore.dev>
References: <574097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574097/commits/5eed6997599412d97a3fe3eef51fb10ea7db3ca7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 72 +++++++++----------
 1 file changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 18738723de84..bf5c4b4ee4f2 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -742,12 +742,12 @@
     };
     erlang = buildGrammar {
       language = "erlang";
-      version = "0.0.0+rev=6ba4c76";
+      version = "0.0.0+rev=0386a11";
       src = fetchFromGitHub {
         owner = "WhatsApp";
         repo = "tree-sitter-erlang";
-        rev = "6ba4c762eb3065495e3db85697ffeecdf364ce35";
-        hash = "sha256-ehRlRUXrg9EjeBLwgkJEMxuApXRdbIB8Y8xDICA8rrI=";
+        rev = "0386a11c835950f5e1ebfbcbf49863d8495de4e0";
+        hash = "sha256-K4ytlHKE5YW8gu1YvXVv9bKrpU6o0I7NNP0kXcV4mSk=";
       };
       meta.homepage = "https://github.com/WhatsApp/tree-sitter-erlang";
     };
@@ -775,12 +775,12 @@
     };
     fennel = buildGrammar {
       language = "fennel";
-      version = "0.0.0+rev=3f0f6b2";
+      version = "0.0.0+rev=8c0d338";
       src = fetchFromGitHub {
         owner = "alexmozaidze";
         repo = "tree-sitter-fennel";
-        rev = "3f0f6b24d599e92460b969aabc4f4c5a914d15a0";
-        hash = "sha256-jk9Misdfdso/h/lK/o9FTorK6DbNJPrZs/aw+3r/H1M=";
+        rev = "8c0d338cdb95285eb5d59a70b513ddaae374786c";
+        hash = "sha256-c8PbRObVPxWbU/B1D6M3FARfL2h+jX3809FjqmunY7A=";
       };
       meta.homepage = "https://github.com/alexmozaidze/tree-sitter-fennel";
     };
@@ -1397,12 +1397,12 @@
     };
     idl = buildGrammar {
       language = "idl";
-      version = "0.0.0+rev=b5ecf51";
+      version = "0.0.0+rev=bba2a7b";
       src = fetchFromGitHub {
         owner = "cathaysia";
         repo = "tree-sitter-idl";
-        rev = "b5ecf511e542e43313ba4602bdb206a08cb06232";
-        hash = "sha256-xicg2PNvB/xmkmgCWAaZ7bVzYLO61MyRkwBdEKQCqc4=";
+        rev = "bba2a7b82ee5a6619463da9871adf4bdc7ff08c6";
+        hash = "sha256-lXle+wgFn/2+K+mCbMObQtU3F9Yck3ZXaAH2XPDkT2k=";
       };
       meta.homepage = "https://github.com/cathaysia/tree-sitter-idl";
     };
@@ -1477,12 +1477,12 @@
     };
     javadoc = buildGrammar {
       language = "javadoc";
-      version = "0.0.0+rev=4e9e1db";
+      version = "0.0.0+rev=c760949";
       src = fetchFromGitHub {
         owner = "rmuir";
         repo = "tree-sitter-javadoc";
-        rev = "4e9e1db7a116244aaa248f0cf58ca058694a0de4";
-        hash = "sha256-PPq8SNVowtYYIsMGU1F6QvIPb7Ry56I7AHMeBU0sq+Q=";
+        rev = "c760949aa76745f9f6f7b023cccfe5f01679ae90";
+        hash = "sha256-do/WIKHj3s/5sVaoPnkECAyTAMDOU8ortglHJMtyIvY=";
       };
       meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
     };
@@ -1931,12 +1931,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=15c6e3f";
+      version = "0.0.0+rev=af7b4c1";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "15c6e3f56467c6ff215d3a15de0ef1167439c9cc";
-        hash = "sha256-IN+VZsN46R0NVouWaI6p9YxujHKeiLDOFBhwFvu4QOM=";
+        rev = "af7b4c17d4c6b5b94b8f46920af707189582c608";
+        hash = "sha256-qoGJboFCrJvSmJkLpv4LvdRaxSMZhFm63jdJnBZdJVo=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2012,12 +2012,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=f5b1119";
+      version = "0.0.0+rev=f9765b7";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "f5b1119859a538ad63232c41e4fe5e35b095c054";
-        hash = "sha256-hKFWvSx4VLtlvByBnJVLS+XmhBQ3SEeqt9Gftoa0uTQ=";
+        rev = "f9765b709987418e7526cca8b9dcf73429ddf169";
+        hash = "sha256-5bP1KCksWjK05VoyfTOwkfOCijEe0f3+6Xn2oxSevIQ=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2153,24 +2153,24 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=f678e35";
+      version = "0.0.0+rev=83361c9";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "f678e356280566100e7eed21716d6f59abdf96b7";
-        hash = "sha256-teMMSUPOlxzA+0edCIbxyvf/zoO3HBgDcKsoBVaOL40=";
+        rev = "83361c941fe6b9d02f60c0b2c77d962ed4d12915";
+        hash = "sha256-6TxIb51cX2L84M7l0nKVxgu8XxUoRQnmah7hLQm8JN8=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
     };
     php = buildGrammar {
       language = "php";
-      version = "0.0.0+rev=92b5271";
+      version = "0.0.0+rev=58d5643";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "92b5271b60bec77fb65b5e5bc41561e8dac81299";
-        hash = "sha256-EkKYb9jatSl0/o+7tO2O3vx44ufDmZ4YJ/6t4il/Yk0=";
+        rev = "58d5643086ae60e93a3746cca648363ee97c8761";
+        hash = "sha256-L8c2OkkwryR5wpqYS++Zn8ZJ85wr//dvH2oe1PJcE8o=";
       };
       location = "php";
       passthru.requires = [
@@ -2180,12 +2180,12 @@
     };
     php_only = buildGrammar {
       language = "php_only";
-      version = "0.0.0+rev=92b5271";
+      version = "0.0.0+rev=58d5643";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "92b5271b60bec77fb65b5e5bc41561e8dac81299";
-        hash = "sha256-EkKYb9jatSl0/o+7tO2O3vx44ufDmZ4YJ/6t4il/Yk0=";
+        rev = "58d5643086ae60e93a3746cca648363ee97c8761";
+        hash = "sha256-L8c2OkkwryR5wpqYS++Zn8ZJ85wr//dvH2oe1PJcE8o=";
       };
       location = "php_only";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-php";
@@ -2325,12 +2325,12 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=be5691c";
+      version = "0.0.0+rev=d7d1542";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "be5691cf82ca284f83e68b9c8cdc4cac5d7fa208";
-        hash = "sha256-AdaEJPzekM5olFNrwqQXXnE1jvI/U2/zDgN8dyZbtnY=";
+        rev = "d7d15427321da271cb1c25c12735e180ef981473";
+        hash = "sha256-eXaCE9tGy7p/yoSqwU6KCb8yIzULny3vTyJesElmSKg=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
     };
@@ -3029,12 +3029,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=35245fb";
+      version = "0.0.0+rev=171fa3b";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "35245fbfee2fccf16273c6f4299438fb76875970";
-        hash = "sha256-uHlltkIrkbWHLNasn346h9v4MXzvhF8O+uNQNt3pkvA=";
+        rev = "171fa3bc343233fe07f5e17205aaada33d778825";
+        hash = "sha256-b796GJV0n0WgxGhxgmBEr/BrzisuJ1EICYnIZh7c0Pc=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3130,12 +3130,12 @@
     };
     templ = buildGrammar {
       language = "templ";
-      version = "0.0.0+rev=94d4086";
+      version = "0.0.0+rev=2c0a72e";
       src = fetchFromGitHub {
         owner = "vrischmann";
         repo = "tree-sitter-templ";
-        rev = "94d40865c15ebbaff9ed11dde5d6490b0f5de092";
-        hash = "sha256-WEDz1Z3iwh3X8DqwQpzf/dl0uOLlOmDsm5k7YhbBDow=";
+        rev = "2c0a72e907d2a95a7b6dd29703e38c95818e956a";
+        hash = "sha256-YcGOypjKHl3hhUGxxlOA9jQqpN0w67dpUKSonBjkhjI=";
       };
       meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
     };
