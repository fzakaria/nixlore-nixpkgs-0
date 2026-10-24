From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] vimPlugins.nvim-treesitter: update grammars
Date: Sat, 24 Oct 2026 04:17:00 +0000
Message-ID: <578161.patch.a9189ace2cd3@nixpkgs.nixlore.dev>
In-Reply-To: <578161@nixpkgs.nixlore.dev>
References: <578161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578161/commits/a9189ace2cd3e33398fc7975c541fac2ba9766d1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 102 +++++++++---------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index bf5c4b4ee4f2..d10a0182e926 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -27,12 +27,12 @@
   parsers = {
     ada = buildGrammar {
       language = "ada";
-      version = "0.0.0+rev=dd5fa4c";
+      version = "0.0.0+rev=a45fd9c";
       src = fetchFromGitHub {
         owner = "briot";
         repo = "tree-sitter-ada";
-        rev = "dd5fa4cdb3aba91abc687aa68fb1431396fce6a6";
-        hash = "sha256-0D9TgpEDos6vlgTjQCJjJQblpPaSgjg7uG7SB371DFM=";
+        rev = "a45fd9c65a791cbe7d146e85a53fbe43a6d52a61";
+        hash = "sha256-3PC7gtVH2jZQDoSENT3i/lLt0PFoKyRnKua68mTt9s8=";
       };
       meta.homepage = "https://github.com/briot/tree-sitter-ada";
     };
@@ -465,12 +465,12 @@
     };
     cue = buildGrammar {
       language = "cue";
-      version = "0.0.0+rev=dd7b90e";
+      version = "0.0.0+rev=ba43567";
       src = fetchFromGitHub {
         owner = "eonpatapon";
         repo = "tree-sitter-cue";
-        rev = "dd7b90e0770ff18070c515937ba3c3d6d93db00e";
-        hash = "sha256-9PwcWEz8sfJ4v+xeFGGI2JHXq5X1oI5K0mRvCEWDjgA=";
+        rev = "ba4356732fcf8b203f7f98cfb6e70390d5dc1da8";
+        hash = "sha256-pi4q9j5DLp3Fi+jW10UKK667waoIU60FEZKfgJWtumI=";
       };
       meta.homepage = "https://github.com/eonpatapon/tree-sitter-cue";
     };
@@ -498,12 +498,12 @@
     };
     dart = buildGrammar {
       language = "dart";
-      version = "0.0.0+rev=be07cf7";
+      version = "0.0.0+rev=3f0c7a8";
       src = fetchFromGitHub {
         owner = "UserNobody14";
         repo = "tree-sitter-dart";
-        rev = "be07cf7118d3dba06236a3f19541685a68209934";
-        hash = "sha256-BPy4K3mjVBFdAtkVJBa8JCaWwRiO73khO32lh0rlcfw=";
+        rev = "3f0c7a8309d89927e7cc6bef39569c815fddb2e5";
+        hash = "sha256-4LL6asiSdDLDXIPtGoXdDVqPMzK0BNshbMmNwebTCxA=";
       };
       meta.homepage = "https://github.com/UserNobody14/tree-sitter-dart";
     };
@@ -742,12 +742,12 @@
     };
     erlang = buildGrammar {
       language = "erlang";
-      version = "0.0.0+rev=0386a11";
+      version = "0.0.0+rev=62c82e6";
       src = fetchFromGitHub {
         owner = "WhatsApp";
         repo = "tree-sitter-erlang";
-        rev = "0386a11c835950f5e1ebfbcbf49863d8495de4e0";
-        hash = "sha256-K4ytlHKE5YW8gu1YvXVv9bKrpU6o0I7NNP0kXcV4mSk=";
+        rev = "62c82e67b73e13f3ef06e4c8c07ff035a8235d30";
+        hash = "sha256-tATOid/RrhzQw6I0gWxaNqzCYx/MG2XNmLYWoTrs1XQ=";
       };
       meta.homepage = "https://github.com/WhatsApp/tree-sitter-erlang";
     };
@@ -1060,12 +1060,12 @@
     };
     gnuplot = buildGrammar {
       language = "gnuplot";
-      version = "0.0.0+rev=v4.1.0";
+      version = "0.0.0+rev=v4.2.1";
       src = fetchFromGitHub {
         owner = "dpezto";
         repo = "tree-sitter-gnuplot";
-        tag = "v4.1.0";
-        hash = "sha256-iLzFa6hpYj1ZbSWrl6cK7AskgOn+hMDbYf76U/RjAQs=";
+        tag = "v4.2.1";
+        hash = "sha256-0cWMl/2VY9WHw2fJbVKRaJhyFJw0HsQjyuQZdmwzl9M=";
       };
       meta.homepage = "https://github.com/dpezto/tree-sitter-gnuplot";
     };
@@ -1375,12 +1375,12 @@
     };
     hurl = buildGrammar {
       language = "hurl";
-      version = "0.0.0+rev=597efbd";
+      version = "0.0.0+rev=3343774";
       src = fetchFromGitHub {
         owner = "pfeiferj";
         repo = "tree-sitter-hurl";
-        rev = "597efbd7ce9a814bb058f48eabd055b1d1e12145";
-        hash = "sha256-sQjjx3DGfi0l8/XNOIoyFYAcDpaQOkD4Ics3g6vkgjM=";
+        rev = "3343774c9dff87570dd5d5b90d5e92405678d1d5";
+        hash = "sha256-3CUxaokNyayxxZ8u2LVXBmaiVuzCJL5UarE/cKlYVZw=";
       };
       meta.homepage = "https://github.com/pfeiferj/tree-sitter-hurl";
     };
@@ -1430,12 +1430,12 @@
     };
     inko = buildGrammar {
       language = "inko";
-      version = "0.0.0+rev=v0.8.0";
+      version = "0.0.0+rev=v0.9.0";
       src = fetchFromGitHub {
         owner = "inko-lang";
         repo = "tree-sitter-inko";
-        tag = "v0.8.0";
-        hash = "sha256-Jud0/5vgm3hF94lXu2i6rxHHvpMWFH3y5ye9jIrjmZk=";
+        tag = "v0.9.0";
+        hash = "sha256-thSOSJLxRztyp3krxS2yGUTCof42JotCcFmK08/Lb4M=";
       };
       meta.homepage = "https://github.com/inko-lang/tree-sitter-inko";
     };
@@ -1931,12 +1931,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=af7b4c1";
+      version = "0.0.0+rev=103d1d8";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "af7b4c17d4c6b5b94b8f46920af707189582c608";
-        hash = "sha256-qoGJboFCrJvSmJkLpv4LvdRaxSMZhFm63jdJnBZdJVo=";
+        rev = "103d1d89836cf07d986ad7c0aeca5f154e4574d7";
+        hash = "sha256-pLvXWLTFkWP7bdR1oafZE/GI8QorT8jkTQdtY+w947U=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2012,12 +2012,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=f9765b7";
+      version = "0.0.0+rev=32c3ce9";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "f9765b709987418e7526cca8b9dcf73429ddf169";
-        hash = "sha256-5bP1KCksWjK05VoyfTOwkfOCijEe0f3+6Xn2oxSevIQ=";
+        rev = "32c3ce98afdafc2ec9aedf0280a678750f76254c";
+        hash = "sha256-dYEMpf6vZEFcKCIEHYKsLisxm1kC/GRgDbsgEVo2q94=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2153,12 +2153,12 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=83361c9";
+      version = "0.0.0+rev=775e75a";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "83361c941fe6b9d02f60c0b2c77d962ed4d12915";
-        hash = "sha256-6TxIb51cX2L84M7l0nKVxgu8XxUoRQnmah7hLQm8JN8=";
+        rev = "775e75a51c1230fccbde7d607cd6d424b0ce1016";
+        hash = "sha256-QAGsCqX8h7j97re9rUubnvcm+yilMKg+NfDdNl+74JE=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
@@ -2325,12 +2325,12 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=d7d1542";
+      version = "0.0.0+rev=1836649";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "d7d15427321da271cb1c25c12735e180ef981473";
-        hash = "sha256-eXaCE9tGy7p/yoSqwU6KCb8yIzULny3vTyJesElmSKg=";
+        rev = "18366491f37d43d6d5d02cbb1e79b650b5728145";
+        hash = "sha256-a75DENYm8VARDxnmCrh/08CUzyKGf5q1qbxvIcm+TBU=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
     };
@@ -2703,12 +2703,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=db390f3";
+      version = "0.0.0+rev=8ba1d41";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "db390f312a54b04b13790e1767bfac32665c17ac";
-        hash = "sha256-3RVv9bI0KUBWehf2+x9ZRHFrfUabyq2zK/G3SjNdAes=";
+        rev = "8ba1d41d3bf01bd1aa0609172b9486743c8c3ded";
+        hash = "sha256-QoXIewg9vn+r+bAe5kHgJfvc6+0ChxZPcYDvQGYuL6M=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2725,12 +2725,12 @@
     };
     scheme = buildGrammar {
       language = "scheme";
-      version = "0.0.0+rev=1b112d9";
+      version = "0.0.0+rev=45c7246";
       src = fetchFromGitHub {
         owner = "6cdh";
         repo = "tree-sitter-scheme";
-        rev = "1b112d9571e4f62fb3d095d52a51f1da7756fb94";
-        hash = "sha256-7bMxrSeJpIIYkD8brP6oIW2F9ePYRsx1l2ZRfx6yGwM=";
+        rev = "45c72463ac4260ef6e07d1c0642ed43d4e9957b4";
+        hash = "sha256-O5OgzuYtAeSx33JYmxg5GoIV7nUB9iGm1nEcJjJ+rA0=";
       };
       meta.homepage = "https://github.com/6cdh/tree-sitter-scheme";
     };
@@ -3029,12 +3029,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=171fa3b";
+      version = "0.0.0+rev=9e3b87f";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "171fa3bc343233fe07f5e17205aaada33d778825";
-        hash = "sha256-b796GJV0n0WgxGhxgmBEr/BrzisuJ1EICYnIZh7c0Pc=";
+        rev = "9e3b87f66f1fd2f3b931376fd3723ab788e337c3";
+        hash = "sha256-OrSTsUfZMpRO8CN7Fk195rmAb/niT1jeVnZ+b9/3FCM=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3074,12 +3074,12 @@
     };
     t32 = buildGrammar {
       language = "t32";
-      version = "0.0.0+rev=11947ac";
+      version = "0.0.0+rev=ee48a9a";
       src = fetchFromGitHub {
         owner = "xasc";
         repo = "tree-sitter-t32";
-        rev = "11947ac01ba681fb6f62667cb1447354833f4a5b";
-        hash = "sha256-hs0JHC4SOC4LvBQTMv/kKDQnW590p6waPHuO58CUaUw=";
+        rev = "ee48a9a8a1314698b26af74e1397af6a8dd13f45";
+        hash = "sha256-tM0xN+boHCJzK16jRZKQYk/KkwEBut7KGZxj8KDHMMg=";
       };
       meta.homepage = "https://github.com/xasc/tree-sitter-t32";
     };
@@ -3349,12 +3349,12 @@
     };
     unison = buildGrammar {
       language = "unison";
-      version = "0.0.0+rev=10365cc";
+      version = "0.0.0+rev=f336027";
       src = fetchFromGitHub {
         owner = "kylegoetz";
         repo = "tree-sitter-unison";
-        rev = "10365cc70ab2b2de85ea7ab35cf6b7636c36ce8b";
-        hash = "sha256-l6X2x5lGlUhyf6Pr6lWd4aWacz7vmvtHVyM4qqPO8zg=";
+        rev = "f3360279ea9e788e52a725b7dec8509bc44cae45";
+        hash = "sha256-PHhAis28cv3KzxHk/VaiLOnxAGIwIs6rd6UTpPE9yMo=";
       };
       generate = true;
       meta.homepage = "https://github.com/kylegoetz/tree-sitter-unison";
@@ -3450,12 +3450,12 @@
     };
     vimdoc = buildGrammar {
       language = "vimdoc";
-      version = "0.0.0+rev=23daa41";
+      version = "0.0.0+rev=13add92";
       src = fetchFromGitHub {
         owner = "neovim";
         repo = "tree-sitter-vimdoc";
-        rev = "23daa416c1ff5d15f59a1aa648f031d6e3ee15c5";
-        hash = "sha256-SG5oz/vXz1rdCjzAo2bE3xz107Hc+qOqfsC5V+j0X1I=";
+        rev = "13add92d357b69646c080a8028b82ffb106faf7a";
+        hash = "sha256-rRH3RhZGuBTW7S4pzvvGlDl2YPc426/ZEbLlhZWkvtw=";
       };
       meta.homepage = "https://github.com/neovim/tree-sitter-vimdoc";
     };
