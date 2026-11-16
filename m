From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 16 Nov 2026 10:39:42 +0000
Message-ID: <588961.patch.0e069d09a7de@nixpkgs.nixlore.dev>
In-Reply-To: <588961@nixpkgs.nixlore.dev>
References: <588961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588961/commits/0e069d09a7deb0c2d8e4887af0405676278a733d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 102 +++++++++---------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index f582b384c6f3..d310caa53b9c 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -63,12 +63,12 @@
     };
     apex = buildGrammar {
       language = "apex";
-      version = "0.0.0+rev=218083d";
+      version = "0.0.0+rev=1a4baf2";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
-        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
+        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
+        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
       };
       location = "apex";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -158,12 +158,12 @@
     };
     beancount = buildGrammar {
       language = "beancount";
-      version = "0.0.0+rev=c8a9780";
+      version = "0.0.0+rev=97e38a1";
       src = fetchFromGitHub {
         owner = "polarmutex";
         repo = "tree-sitter-beancount";
-        rev = "c8a9780610dbe8ade4888045b1f2caa7a0a9d8aa";
-        hash = "sha256-5gFTocO/io5jg3zJ5U9Z46BgNqqgap0afM4VlpTyaGA=";
+        rev = "97e38a1f9a20ec3d34ea9381bb45f2ba988c0de0";
+        hash = "sha256-IDexL7j1GX0JBkhUE8kKypUk1RUW0gAedUDreb1cZ5U=";
       };
       meta.homepage = "https://github.com/polarmutex/tree-sitter-beancount";
     };
@@ -830,12 +830,12 @@
     };
     fortran = buildGrammar {
       language = "fortran";
-      version = "0.0.0+rev=72f8759";
+      version = "0.0.0+rev=d05165a";
       src = fetchFromGitHub {
         owner = "stadelmanma";
         repo = "tree-sitter-fortran";
-        rev = "72f8759dea28ff6671e0868a9ed5ad4a18413917";
-        hash = "sha256-s6QfWAu7zDkQjn4H28BAaIEIOGd/0F0h/59OOtZKNw8=";
+        rev = "d05165a6f0bd044ba1f89865927a752dd5168e66";
+        hash = "sha256-sDFUcbmsMpmvoWbsphbxVtQewBjBQlfhAp3odREIhP0=";
       };
       meta.homepage = "https://github.com/stadelmanma/tree-sitter-fortran";
     };
@@ -1758,12 +1758,12 @@
     };
     liquidsoap = buildGrammar {
       language = "liquidsoap";
-      version = "0.0.0+rev=087fc44";
+      version = "0.0.0+rev=91ac373";
       src = fetchFromGitHub {
         owner = "savonet";
         repo = "tree-sitter-liquidsoap";
-        rev = "087fc44803a167ded3494ae2b38594dff18d4e50";
-        hash = "sha256-+lQYzOerHAChsjmzHKBIIG/X+KhMbcxFKFoQMcatgGY=";
+        rev = "91ac373040bf680ece3e2eea69735b3c38a3766c";
+        hash = "sha256-PnXIKRY8BNF3JLpij0DbJ2HgdjMFsEN+G86DvtjeMIM=";
       };
       meta.homepage = "https://github.com/savonet/tree-sitter-liquidsoap";
     };
@@ -2001,12 +2001,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=e9f1506";
+      version = "0.0.0+rev=64d4f78";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "e9f150648a7e0015b77f4c9b315648b389d6364e";
-        hash = "sha256-3PzsXmRz+38ahV1oH8+JBkZnrb8Sjp1Rf7lyPQNrbTA=";
+        rev = "64d4f7827dc1a8c7c88108ffdb47b961a729df05";
+        hash = "sha256-iJms78TJKREjwGYea4X9895dhdJK5cMQDmG5y/A8TCA=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2023,12 +2023,12 @@
     };
     nu = buildGrammar {
       language = "nu";
-      version = "0.0.0+rev=4f577aa";
+      version = "0.0.0+rev=0c3f6df";
       src = fetchFromGitHub {
         owner = "nushell";
         repo = "tree-sitter-nu";
-        rev = "4f577aaa735154f934594b598a69ed7b1b707cf6";
-        hash = "sha256-kORiz85hud0dCGW+k/qEBew+4493a6Ij8qrT5+mFoGE=";
+        rev = "0c3f6dfbc30d7713dcbb15b10954f2dee86ef63c";
+        hash = "sha256-8y38dV2NbfCgkBY+CVGUFrKLYlhvg7aSIkI8FkbbbG0=";
       };
       meta.homepage = "https://github.com/nushell/tree-sitter-nu";
     };
@@ -2059,24 +2059,24 @@
     };
     ocaml = buildGrammar {
       language = "ocaml";
-      version = "0.0.0+rev=3b2e14e";
+      version = "0.0.0+rev=a1c562e";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "3b2e14e0697d405c9aa0beddfa09b71f45abc504";
-        hash = "sha256-LCo26uRKZk0vnvkqXBpH1RofJXf16YfqMaBe0bfxyBY=";
+        rev = "a1c562e73ab787dcc69fdc2e5510c53bbce5364f";
+        hash = "sha256-Vt7VE7qJ92f3lwcPkHfGeW9HxfO2uh/1s9B8TVZSXG8=";
       };
       location = "grammars/ocaml";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-ocaml";
     };
     ocaml_interface = buildGrammar {
       language = "ocaml_interface";
-      version = "0.0.0+rev=3b2e14e";
+      version = "0.0.0+rev=a1c562e";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "3b2e14e0697d405c9aa0beddfa09b71f45abc504";
-        hash = "sha256-LCo26uRKZk0vnvkqXBpH1RofJXf16YfqMaBe0bfxyBY=";
+        rev = "a1c562e73ab787dcc69fdc2e5510c53bbce5364f";
+        hash = "sha256-Vt7VE7qJ92f3lwcPkHfGeW9HxfO2uh/1s9B8TVZSXG8=";
       };
       location = "grammars/interface";
       passthru.requires = [
@@ -2142,12 +2142,12 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=80781e3";
+      version = "0.0.0+rev=5e30b91";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "80781e3dd98108199a3a1b5860f00fac22088b79";
-        hash = "sha256-Ihe28B0YGxWI/A43rIxDCb/66A/RMn1UjFRs2tZY//s=";
+        rev = "5e30b919b86ea7dfbf8525537e1523af235e140d";
+        hash = "sha256-/xKoprd0SxjRw0d6d/8GNmS3r9Ts4OhnsWPUhwacW1o=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
@@ -2692,12 +2692,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=5de5a82";
+      version = "0.0.0+rev=c1e2b1a";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "5de5a8221654cc548eabb72fea59b1765ba917fb";
-        hash = "sha256-XjqzLJ0JNF6akKRxIg+0TXgVB1uAUJ9kGyuscGKrKFw=";
+        rev = "c1e2b1adf4fd4a2db26ffe6956548864d66a282b";
+        hash = "sha256-PvSQfOPXHICatQARizi/KM8KaBjbr0Sy1MXf5E20p40=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2739,12 +2739,12 @@
     };
     sflog = buildGrammar {
       language = "sflog";
-      version = "0.0.0+rev=218083d";
+      version = "0.0.0+rev=1a4baf2";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
-        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
+        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
+        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
       };
       location = "sflog";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -2839,24 +2839,24 @@
     };
     soql = buildGrammar {
       language = "soql";
-      version = "0.0.0+rev=218083d";
+      version = "0.0.0+rev=1a4baf2";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
-        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
+        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
+        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
       };
       location = "soql";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
     };
     sosl = buildGrammar {
       language = "sosl";
-      version = "0.0.0+rev=218083d";
+      version = "0.0.0+rev=1a4baf2";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
-        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
+        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
+        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
       };
       location = "sosl";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -2896,12 +2896,12 @@
     };
     sql = buildGrammar {
       language = "sql";
-      version = "0.0.0+rev=174cebb";
+      version = "0.0.0+rev=2d08852";
       src = fetchFromGitHub {
         owner = "derekstride";
         repo = "tree-sitter-sql";
-        rev = "174cebb880f10bc7c5a24aa289431949d26d3c09";
-        hash = "sha256-EYGQteSMLFe0W2W/4DjeWKMb245VItdrwuiW77uZk+U=";
+        rev = "2d088525f3f986108d969dab526a0d7129281e24";
+        hash = "sha256-WX5KyOFYlDm5aM5c8qCeYEDA2JqUBnIhQmFmGRhR7z8=";
       };
       meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
     };
@@ -3018,12 +3018,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=9e3b87f";
+      version = "0.0.0+rev=a1d4a7b";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "9e3b87f66f1fd2f3b931376fd3723ab788e337c3";
-        hash = "sha256-OrSTsUfZMpRO8CN7Fk195rmAb/niT1jeVnZ+b9/3FCM=";
+        rev = "a1d4a7b80260bf960f9e25198cddecbe5e6c46aa";
+        hash = "sha256-lJQqGOYDGWbUxXrQRdM7v9q5U37UWwURaSgwyD65c+U=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3052,12 +3052,12 @@
     };
     systemverilog = buildGrammar {
       language = "systemverilog";
-      version = "0.0.0+rev=08c5e37";
+      version = "0.0.0+rev=73d7620";
       src = fetchFromGitHub {
         owner = "gmlarumbe";
         repo = "tree-sitter-systemverilog";
-        rev = "08c5e379b9b6022d4c433a9249e6d54dedd051ba";
-        hash = "sha256-29YZV0qKakKxDJ2C0ej+pSdS9J3F3160zmIjk+8s8qw=";
+        rev = "73d7620ffdc467aab3c2089be9be5cbbc1be2eaa";
+        hash = "sha256-28+dDWi0LqAKJPUktLg21lUANLGnEAtW8ClFTfOpDs0=";
       };
       meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
     };
@@ -3096,12 +3096,12 @@
     };
     tcl = buildGrammar {
       language = "tcl";
-      version = "0.0.0+rev=850a72a";
+      version = "0.0.0+rev=90e87ed";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-tcl";
-        rev = "850a72ab6436e06645b33b11cfa60cbdb04b1f01";
-        hash = "sha256-ay0MMCB4MRzS8eV+ZnpD37udkiL6GVDLgI90Q+2gjdM=";
+        rev = "90e87ed495a04fd0bf18db4be12b7033cd7402f6";
+        hash = "sha256-ZKGomeCp1skvj7ES0LWuGvcnjTwTCLcSLMoKHFhygzs=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-tcl";
     };
