From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 23 Nov 2026 10:46:33 +0000
Message-ID: <592074.patch.535107bbb0f5@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/535107bbb0f5d3310d5ee67c35ab6277bbfabcef
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 102 +++++++++---------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index c3c2e9b5bf74..f9bd4e55eec4 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -731,12 +731,12 @@
     };
     erlang = buildGrammar {
       language = "erlang";
-      version = "0.0.0+rev=62c82e6";
+      version = "0.0.0+rev=d40106a";
       src = fetchFromGitHub {
         owner = "WhatsApp";
         repo = "tree-sitter-erlang";
-        rev = "62c82e67b73e13f3ef06e4c8c07ff035a8235d30";
-        hash = "sha256-tATOid/RrhzQw6I0gWxaNqzCYx/MG2XNmLYWoTrs1XQ=";
+        rev = "d40106aa0d6077beea08c5e14b901d98ab79d224";
+        hash = "sha256-4Bm3+A8XXBmwHdBukkVuy2lJ8SrS1dVRENZjBwOCLJ8=";
       };
       meta.homepage = "https://github.com/WhatsApp/tree-sitter-erlang";
     };
@@ -852,12 +852,12 @@
     };
     fsharp = buildGrammar {
       language = "fsharp";
-      version = "0.0.0+rev=aefd0c8";
+      version = "0.0.0+rev=a194128";
       src = fetchFromGitHub {
         owner = "ionide";
         repo = "tree-sitter-fsharp";
-        rev = "aefd0c8741bdf3aeb827a228aa4a996a6536697e";
-        hash = "sha256-mFZaHFq1hdJfCKfxgmiHwX1BXYl0r46ncZ6dDPo2aII=";
+        rev = "a19412828aec9150b8696cb6597396092b36336e";
+        hash = "sha256-0QVcjbjJ5pCC+z5wzmUxIrcSzuLs1ae0pr9t3VBBjhQ=";
       };
       location = "fsharp";
       meta.homepage = "https://github.com/ionide/tree-sitter-fsharp";
@@ -1049,12 +1049,12 @@
     };
     gnuplot = buildGrammar {
       language = "gnuplot";
-      version = "0.0.0+rev=v4.2.1";
+      version = "0.0.0+rev=v5.0.0";
       src = fetchFromGitHub {
         owner = "dpezto";
         repo = "tree-sitter-gnuplot";
-        tag = "v4.2.1";
-        hash = "sha256-0cWMl/2VY9WHw2fJbVKRaJhyFJw0HsQjyuQZdmwzl9M=";
+        tag = "v5.0.0";
+        hash = "sha256-Itp9MYax/LZZnT4AQOJhjw7ewUE9b5d5yGcLBBZW9BQ=";
       };
       meta.homepage = "https://github.com/dpezto/tree-sitter-gnuplot";
     };
@@ -1876,12 +1876,12 @@
     };
     matlab = buildGrammar {
       language = "matlab";
-      version = "0.0.0+rev=ff2f83d";
+      version = "0.0.0+rev=1bdb8cf";
       src = fetchFromGitHub {
         owner = "acristoffers";
         repo = "tree-sitter-matlab";
-        rev = "ff2f83da49bb06128c4cfd055e7c95c05c77cded";
-        hash = "sha256-fgZmVL9tbU8woGD8XI6tWFe/DJ9DKRfCSgz+5ZeVYmQ=";
+        rev = "1bdb8cf5e73620892a199f659ceb9c06d02e4b2f";
+        hash = "sha256-XY+ssw17LFZbwreI4pNRy7mr3quiYDagCClLJauUAQE=";
       };
       meta.homepage = "https://github.com/acristoffers/tree-sitter-matlab";
     };
@@ -2001,12 +2001,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=64d4f78";
+      version = "0.0.0+rev=0645c95";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "64d4f7827dc1a8c7c88108ffdb47b961a729df05";
-        hash = "sha256-iJms78TJKREjwGYea4X9895dhdJK5cMQDmG5y/A8TCA=";
+        rev = "0645c95c47b272f23d15c1e83446973401bd1a53";
+        hash = "sha256-xbApZkIzNf4jrdhgqZlq5V8IaqlC7WOAGpyMCABk290=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2142,24 +2142,24 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=5e30b91";
+      version = "0.0.0+rev=b509385";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "5e30b919b86ea7dfbf8525537e1523af235e140d";
-        hash = "sha256-/xKoprd0SxjRw0d6d/8GNmS3r9Ts4OhnsWPUhwacW1o=";
+        rev = "b5093852a9403eefd1ff87ea932bae141737d57c";
+        hash = "sha256-Ll923NtSul0fG0z80RmceL52fHVI9fG3YeOp9BPw9XI=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
     };
     php = buildGrammar {
       language = "php";
-      version = "0.0.0+rev=58d5643";
+      version = "0.0.0+rev=c1e1349";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "58d5643086ae60e93a3746cca648363ee97c8761";
-        hash = "sha256-L8c2OkkwryR5wpqYS++Zn8ZJ85wr//dvH2oe1PJcE8o=";
+        rev = "c1e13490bd656b8869cd47e6f74997ed46750a08";
+        hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
       };
       location = "php";
       passthru.requires = [
@@ -2169,12 +2169,12 @@
     };
     php_only = buildGrammar {
       language = "php_only";
-      version = "0.0.0+rev=58d5643";
+      version = "0.0.0+rev=c1e1349";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "58d5643086ae60e93a3746cca648363ee97c8761";
-        hash = "sha256-L8c2OkkwryR5wpqYS++Zn8ZJ85wr//dvH2oe1PJcE8o=";
+        rev = "c1e13490bd656b8869cd47e6f74997ed46750a08";
+        hash = "sha256-gHEWu+kN6gGJSl15R04NBo4XFaBplIPytmL06YyPRh0=";
       };
       location = "php_only";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-php";
@@ -2314,12 +2314,12 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=1836649";
+      version = "0.0.0+rev=68a898a";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "18366491f37d43d6d5d02cbb1e79b650b5728145";
-        hash = "sha256-a75DENYm8VARDxnmCrh/08CUzyKGf5q1qbxvIcm+TBU=";
+        rev = "68a898a1715f1b0fce0d21ae6d1f4e24c60fcb2c";
+        hash = "sha256-U0FGnWXEZ2scsPrnsUeZe5HhgkwHB92dv/7c9w9RRbM=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
     };
@@ -2571,12 +2571,12 @@
     };
     rescript = buildGrammar {
       language = "rescript";
-      version = "0.0.0+rev=cc6a15e";
+      version = "0.0.0+rev=d93f5cb";
       src = fetchFromGitHub {
         owner = "rescript-lang";
         repo = "tree-sitter-rescript";
-        rev = "cc6a15ee6297d493089134cb661a54fc7a13e376";
-        hash = "sha256-4ncL7Wogzd542A0o6ll67R334pCn1rhAjM7fjKR9BGc=";
+        rev = "d93f5cb4187bc233e8d76d2b19f4a2fe3084bce7";
+        hash = "sha256-x6LJFhPOouSvGKHtq+UlXWHOnxOTgtYOwxoBfvpCPKE=";
       };
       meta.homepage = "https://github.com/rescript-lang/tree-sitter-rescript";
     };
@@ -2692,12 +2692,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=c1e2b1a";
+      version = "0.0.0+rev=0d4f555";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "c1e2b1adf4fd4a2db26ffe6956548864d66a282b";
-        hash = "sha256-PvSQfOPXHICatQARizi/KM8KaBjbr0Sy1MXf5E20p40=";
+        rev = "0d4f5551b6768fa46de1714e69b42f69f8a19cde";
+        hash = "sha256-jcUfc85JOrQEO43259Cae8hCue067A9Sr/JFBIw99Mo=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -3018,12 +3018,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=a1d4a7b";
+      version = "0.0.0+rev=fef1236";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "a1d4a7b80260bf960f9e25198cddecbe5e6c46aa";
-        hash = "sha256-lJQqGOYDGWbUxXrQRdM7v9q5U37UWwURaSgwyD65c+U=";
+        rev = "fef1236022ccde2d2bc5c32d4db8947c87a7f848";
+        hash = "sha256-+h6Gtuk48FIKC79hTpm5lcCee2nwmH2xxOQwGZ2+17M=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3052,23 +3052,23 @@
     };
     systemverilog = buildGrammar {
       language = "systemverilog";
-      version = "0.0.0+rev=140d0a1";
+      version = "0.0.0+rev=ad3921b";
       src = fetchFromGitHub {
         owner = "gmlarumbe";
         repo = "tree-sitter-systemverilog";
-        rev = "140d0a103c39423cf2e8647c6bb1ea096440ff8b";
-        hash = "sha256-NktY81nq0rY36CCQzUUCF0h7ETgDJSFWqO/lnEVPczA=";
+        rev = "ad3921ba232ba50cf95935bf07554b63b39a1e39";
+        hash = "sha256-5y/Rer7CPNlO1O4O98mlMFnZvvUT2pMW7VsWWOYsT+4=";
       };
       meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
     };
     t32 = buildGrammar {
       language = "t32";
-      version = "0.0.0+rev=ee48a9a";
+      version = "0.0.0+rev=ee52a02";
       src = fetchFromGitHub {
         owner = "xasc";
         repo = "tree-sitter-t32";
-        rev = "ee48a9a8a1314698b26af74e1397af6a8dd13f45";
-        hash = "sha256-tM0xN+boHCJzK16jRZKQYk/KkwEBut7KGZxj8KDHMMg=";
+        rev = "ee52a02aa28820bd01f448f056fa8a20a55ae254";
+        hash = "sha256-2hev+G+wDfrPlSjsgCKAg5/xvHF90ggWEnHICKl30e4=";
       };
       meta.homepage = "https://github.com/xasc/tree-sitter-t32";
     };
@@ -3384,12 +3384,12 @@
     };
     vala = buildGrammar {
       language = "vala";
-      version = "0.0.0+rev=97e6db3";
+      version = "0.0.0+rev=dff1b1c";
       src = fetchFromGitHub {
         owner = "vala-lang";
         repo = "tree-sitter-vala";
-        rev = "97e6db3c8c73b15a9541a458d8e797a07f588ef4";
-        hash = "sha256-hAekweZGDHVrWVd04RrN+9Jz0D2kode+DpceTlUXii0=";
+        rev = "dff1b1cf0c80ce625902b90359dbd50be6bfdbde";
+        hash = "sha256-2TJJ+69E7FXoe8I2bxJVeSSeN9YTvKnvUi72azZLhy4=";
       };
       meta.homepage = "https://github.com/vala-lang/tree-sitter-vala";
     };
@@ -3406,12 +3406,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=0d5d60b";
+      version = "0.0.0+rev=9227191";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "0d5d60b269c7f9861c2bada7cef58fe62e6e7879";
-        hash = "sha256-wBmJlUFjK1E2nDdz3S+lm3QzVIStRfV2/LIXPiqsGFY=";
+        rev = "9227191efb27264fd10544936126a26cb21522da";
+        hash = "sha256-MJUUqmLKzJxqeS2zIEUWli+ZJfmrkqEeTgIKSSQMiMk=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };
@@ -3439,12 +3439,12 @@
     };
     vimdoc = buildGrammar {
       language = "vimdoc";
-      version = "0.0.0+rev=a13c5c7";
+      version = "0.0.0+rev=cf5f037";
       src = fetchFromGitHub {
         owner = "neovim";
         repo = "tree-sitter-vimdoc";
-        rev = "a13c5c7e09aa2ec2f724ac5c0fdb91a4a7eeabba";
-        hash = "sha256-NEFqR6Qg/JvxmLk27ClEcXkwzYBY7ZwxlEL/1uoLxBQ=";
+        rev = "cf5f03718e699c0e37e4f26a4417fb744c714ba2";
+        hash = "sha256-6W+nXb8EMJ+xELUkMwJlcO4UpenRZxapF7jpxV+ymN4=";
       };
       meta.homepage = "https://github.com/neovim/tree-sitter-vimdoc";
     };
