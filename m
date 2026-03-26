From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] vimPlugins.nvim-treesitter: update grammars
Date: Thu, 26 Mar 2026 03:03:58 +0000
Message-ID: <503577.patch.022ad8d62f43@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/022ad8d62f43f67aea605b0a813fca9dda33a49a
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/nvim-treesitter/generated.nix | 164 +++++++++---------
 1 file changed, 83 insertions(+), 81 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index d624c0793e4f..5ff13153818e 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -75,12 +75,12 @@
     };
     arduino = buildGrammar {
       language = "arduino";
-      version = "0.0.0+rev=53eb391";
+      version = "0.0.0+rev=11dd46c";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-arduino";
-        rev = "53eb391da4c6c5857f8defa2c583c46c2594f565";
-        hash = "sha256-qQVUWCOZ4y9FTsIf0FI3vmYBhLYz4hcqRTo+5C2MYvc=";
+        rev = "11dd46c9ae25135c473c0003a133bb06a484af0c";
+        hash = "sha256-WTAqwfc6iuYPSyRxf1pqCASIh7H1ns6jiaMarNyWEeQ=";
       };
       passthru.requires = [
         "cpp"
@@ -257,12 +257,12 @@
     };
     c3 = buildGrammar {
       language = "c3";
-      version = "0.0.0+rev=24dc1da";
+      version = "0.0.0+rev=78e2ae9";
       src = fetchFromGitHub {
         owner = "c3lang";
         repo = "tree-sitter-c3";
-        rev = "24dc1da56e412a59c9d3ee4ffaf55dac58cc1dd4";
-        hash = "sha256-w2fhyBKWKTxCiCTCN7KbgT3auaWtnb+tKLkKAf2EWk0=";
+        rev = "78e2ae9cff29ef8ca6666006abe80f1236d42996";
+        hash = "sha256-IM2jmaP6ZeV7iGyPCHP71/wsFvPwel3TxyUr51qgTcc=";
       };
       meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
     };
@@ -465,12 +465,12 @@
     };
     cue = buildGrammar {
       language = "cue";
-      version = "0.0.0+rev=be0f609";
+      version = "0.0.0+rev=20bb919";
       src = fetchFromGitHub {
         owner = "eonpatapon";
         repo = "tree-sitter-cue";
-        rev = "be0f609c73cc2929811a9bce0ed90ca71ea87604";
-        hash = "sha256-PDezYVX4JL2KUk9PsOPnJuVMhAJQ7ic7sJwziJB1NXo=";
+        rev = "20bb9195dac00b64c00ee494812abf3bf76f4181";
+        hash = "sha256-q41CTw7/+j+hq9ejM0yusObmAVdi1tbUKzRN59M/QVY=";
       };
       meta.homepage = "https://github.com/eonpatapon/tree-sitter-cue";
     };
@@ -498,12 +498,12 @@
     };
     dart = buildGrammar {
       language = "dart";
-      version = "0.0.0+rev=81638db";
+      version = "0.0.0+rev=0fc19c3";
       src = fetchFromGitHub {
         owner = "UserNobody14";
         repo = "tree-sitter-dart";
-        rev = "81638dbbdb76a0e88ea8c31b95ec76b9625ddb84";
-        hash = "sha256-JDuuatWkZSnj9sbsfutQQOKhuH2vNIaasoDp4iGxIjU=";
+        rev = "0fc19c3a57b1109802af41d2b8f60d8835c5da3a";
+        hash = "sha256-yK4XfjVPABFHf8MjoDge6bmapcybhdIF+49rlXFP+pw=";
       };
       meta.homepage = "https://github.com/UserNobody14/tree-sitter-dart";
     };
@@ -841,12 +841,12 @@
     };
     fortran = buildGrammar {
       language = "fortran";
-      version = "0.0.0+rev=2880b7a";
+      version = "0.0.0+rev=be30d90";
       src = fetchFromGitHub {
         owner = "stadelmanma";
         repo = "tree-sitter-fortran";
-        rev = "2880b7aab4fb7cc618de1ef3d4c6d93b2396c031";
-        hash = "sha256-jXSzFAj+pOIHcfEckHxFBojW7axHI9E0If0UgH3j+Z0=";
+        rev = "be30d90dc7dfa4080b9c4abed3f400c9163a88df";
+        hash = "sha256-Y+HrMtswSmoFWH6YTBHfC1qQafqePOJB8tyoPRIbjQg=";
       };
       meta.homepage = "https://github.com/stadelmanma/tree-sitter-fortran";
     };
@@ -863,12 +863,12 @@
     };
     fsharp = buildGrammar {
       language = "fsharp";
-      version = "0.0.0+rev=2b3c4fa";
+      version = "0.0.0+rev=1c2d935";
       src = fetchFromGitHub {
         owner = "ionide";
         repo = "tree-sitter-fsharp";
-        rev = "2b3c4fae185d5185b5fa1a3d3117cad35f669352";
-        hash = "sha256-tntrmAqY0E+8cdB/CLem54n3WIhsjljFOFeWb+2p0X8=";
+        rev = "1c2d9351d1f731c08cfdc4ed41e63126ae56e462";
+        hash = "sha256-MeYYCVO+KXC2pGYebbQzaK8ZyLAjPm5kBUROCQEn9Cw=";
       };
       location = "fsharp";
       meta.homepage = "https://github.com/ionide/tree-sitter-fsharp";
@@ -944,12 +944,12 @@
     };
     git_rebase = buildGrammar {
       language = "git_rebase";
-      version = "0.0.0+rev=bff4b66";
+      version = "0.0.0+rev=760ba8e";
       src = fetchFromGitHub {
         owner = "the-mikedavis";
         repo = "tree-sitter-git-rebase";
-        rev = "bff4b66b44b020d918d67e2828eada1974a966aa";
-        hash = "sha256-k4C7dJUkvQxIxcaoVmG2cBs/CeYzVqrip2+2mRvHtZc=";
+        rev = "760ba8e34e7a68294ffb9c495e1388e030366188";
+        hash = "sha256-TJ3n3HA51qJPVS40GHqGJ6qK4fE9iFfAYH866uHgdtU=";
       };
       meta.homepage = "https://github.com/the-mikedavis/tree-sitter-git-rebase";
     };
@@ -988,12 +988,12 @@
     };
     gleam = buildGrammar {
       language = "gleam";
-      version = "0.0.0+rev=6ea757f";
+      version = "0.0.0+rev=0bb1b0a";
       src = fetchFromGitHub {
         owner = "gleam-lang";
         repo = "tree-sitter-gleam";
-        rev = "6ea757f7eb8d391dbf24dbb9461990757946dd5e";
-        hash = "sha256-jCzv+PMwjcGrMuNFpKf1qP1ziNaSd3L0V+eukF3ZHjY=";
+        rev = "0bb1b0ae1a3555180ae7b0004851da747fc230d1";
+        hash = "sha256-x6DGHCCVl6w3na69gTtcsewS18VO1nTq8BE01Te/Ua4=";
       };
       meta.homepage = "https://github.com/gleam-lang/tree-sitter-gleam";
     };
@@ -1269,12 +1269,12 @@
     };
     heex = buildGrammar {
       language = "heex";
-      version = "0.0.0+rev=b5a7cb5";
+      version = "0.0.0+rev=3968d6e";
       src = fetchFromGitHub {
         owner = "connorlay";
         repo = "tree-sitter-heex";
-        rev = "b5a7cb5f74dc695a9ff5f04919f872ebc7a895e9";
-        hash = "sha256-hSe3h05IFEKMosB2r/85JnT2kv/krU2Ebaszd+m3j8g=";
+        rev = "3968d6e20b3c4cc234f339eddd6b7d118516e281";
+        hash = "sha256-HHsyiUxkUqKGs3kH/dIW8b89umD7+28M0sfXIt9PuQ8=";
       };
       meta.homepage = "https://github.com/connorlay/tree-sitter-heex";
     };
@@ -1408,12 +1408,12 @@
     };
     idl = buildGrammar {
       language = "idl";
-      version = "0.0.0+rev=e07d329";
+      version = "0.0.0+rev=57c4ba0";
       src = fetchFromGitHub {
         owner = "cathaysia";
         repo = "tree-sitter-idl";
-        rev = "e07d32972b41cc4c02cfd49f9df2abaa3ae54303";
-        hash = "sha256-W7f+laRqXmbYk0qExCXodDeOklLJNgWcE1H0MiFU8Oc=";
+        rev = "57c4ba057415ebe8e184fb11716c985dc3545e5e";
+        hash = "sha256-Y5HGPM2Dbqp+zLBq/SJt5ikdnJGfKujYRfjygpcpSmI=";
       };
       meta.homepage = "https://github.com/cathaysia/tree-sitter-idl";
     };
@@ -1603,12 +1603,12 @@
     };
     just = buildGrammar {
       language = "just";
-      version = "0.0.0+rev=60df3d5";
+      version = "0.0.0+rev=d9da862";
       src = fetchFromGitHub {
         owner = "IndianBoy42";
         repo = "tree-sitter-just";
-        rev = "60df3d5b3fda2a22fdb3621226cafab50b763663";
-        hash = "sha256-cul4U1V42l/nYcCvs2eVA09qSrPi34t0eJ/Pr/Ewfhc=";
+        rev = "d9da862c156020c1a83d3c6ccdda32be6d8a5d4a";
+        hash = "sha256-YV+vab/QqGHVPV1e3wjd0w1nFskJEIU4ukq/yIlojk0=";
       };
       meta.homepage = "https://github.com/IndianBoy42/tree-sitter-just";
     };
@@ -1669,12 +1669,12 @@
     };
     kotlin = buildGrammar {
       language = "kotlin";
-      version = "0.0.0+rev=a1760ba";
+      version = "0.0.0+rev=802fd92";
       src = fetchFromGitHub {
         owner = "fwcd";
         repo = "tree-sitter-kotlin";
-        rev = "a1760ba7178fe76515e7cfe7577deae2335fa57d";
-        hash = "sha256-WYFTrgTB/WvTeRpL3hfU3oLYLMTXpXcX3DfZcp6FElo=";
+        rev = "802fd920c153b02b9d266369a3ef061622f2bbf0";
+        hash = "sha256-q7HTLFw/W1E6GXV2VMuPFKqDvJBv5OHeUK23zuTzZ0s=";
       };
       meta.homepage = "https://github.com/fwcd/tree-sitter-kotlin";
     };
@@ -1725,12 +1725,12 @@
     };
     ledger = buildGrammar {
       language = "ledger";
-      version = "0.0.0+rev=2edce03";
+      version = "0.0.0+rev=22a1ab8";
       src = fetchFromGitHub {
         owner = "cbarrete";
         repo = "tree-sitter-ledger";
-        rev = "2edce0372079896c810c7b218587f2b3fbb7a086";
-        hash = "sha256-1uu+Kcu1M4Z+/7LXZaoxQzo67vJJDzSDo5c8aloqcBA=";
+        rev = "22a1ab8195c1f6e808679f803007756fe7638c6f";
+        hash = "sha256-62xgcEavI5RKi77sbEnx9f3hA4faFeUCw0/uec8Nx3k=";
       };
       meta.homepage = "https://github.com/cbarrete/tree-sitter-ledger";
     };
@@ -1931,12 +1931,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=1cff1bf";
+      version = "0.0.0+rev=90d41fd";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "1cff1bf79135f8effef87d7cee9d3b26d1970ee9";
-        hash = "sha256-wjlVfSbsnJklPCdQPMYfImHVT0OeJSKjuzA1iebWNjc=";
+        rev = "90d41fd327a8a6ded2fb366909ea86d8e31392ea";
+        hash = "sha256-efwVQGp3FR9xtViyfF/ChGg2eBPnm6bf2inmP0nOO+g=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -1987,12 +1987,12 @@
     };
     nim = buildGrammar {
       language = "nim";
-      version = "0.0.0+rev=9b4ede2";
+      version = "0.0.0+rev=3878440";
       src = fetchFromGitHub {
         owner = "alaviss";
         repo = "tree-sitter-nim";
-        rev = "9b4ede21a6ca866d29263f6b66c070961bc622b4";
-        hash = "sha256-3BHcQrLNcXe1RMkV7ECCMzzEukgTlARH3+DDo2M5b0w=";
+        rev = "3878440d9398515ae053c6f6024986e69868bb74";
+        hash = "sha256-mdAT1jTFeVP8TYi4H36sjd826KmxHQ1EZ+8gd37NGfY=";
       };
       passthru.requires = [
         "nim_format_string"
@@ -2045,12 +2045,12 @@
     };
     nu = buildGrammar {
       language = "nu";
-      version = "0.0.0+rev=f4793e3";
+      version = "0.0.0+rev=696d257";
       src = fetchFromGitHub {
         owner = "nushell";
         repo = "tree-sitter-nu";
-        rev = "f4793e3809bb84e78dee260b47085d8203a58d88";
-        hash = "sha256-0tQOALi8079pqy12mGG3eqsqv2FsqVvRnetp4xXKH9s=";
+        rev = "696d257f6b652edb50878a783b30ad7833dec49e";
+        hash = "sha256-G+XuQSqvJ9xRNq4fYiyHK9+AmCNofayPOC6JrFXpcjU=";
       };
       meta.homepage = "https://github.com/nushell/tree-sitter-nu";
     };
@@ -2164,23 +2164,24 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=0c24d00";
+      version = "0.0.0+rev=ea9667d";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "0c24d001dd1921e418fb933d208a7bd7dd3f923a";
-        hash = "sha256-rKu3CGHckXlQnI/bvrQDq40jRO4PAueWKNZJADjmv5A=";
+        rev = "ea9667dc65a816acace002a2b1b099978785ca33";
+        hash = "sha256-siyJfN5s63pPxrSpuzKltgXWeNDytc80MDXo4pz3j7Q=";
       };
+      generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
     };
     php = buildGrammar {
       language = "php";
-      version = "0.0.0+rev=015ce83";
+      version = "0.0.0+rev=3f2465c";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "015ce839db5ae9ceda763bf12e071867fbe8cc89";
-        hash = "sha256-fi4J7/AdV0wcpCg4gqmaE2epN51G4x4V5OHh7WtzGac=";
+        rev = "3f2465c217d0a966d41e584b42d75522f2a3149e";
+        hash = "sha256-RV6wHYVTOFdRYMqXdPw2Ryk3FadJJ4jcJVFjsJG8Ri0=";
       };
       location = "php";
       passthru.requires = [
@@ -2190,12 +2191,12 @@
     };
     php_only = buildGrammar {
       language = "php_only";
-      version = "0.0.0+rev=015ce83";
+      version = "0.0.0+rev=3f2465c";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-php";
-        rev = "015ce839db5ae9ceda763bf12e071867fbe8cc89";
-        hash = "sha256-fi4J7/AdV0wcpCg4gqmaE2epN51G4x4V5OHh7WtzGac=";
+        rev = "3f2465c217d0a966d41e584b42d75522f2a3149e";
+        hash = "sha256-RV6wHYVTOFdRYMqXdPw2Ryk3FadJJ4jcJVFjsJG8Ri0=";
       };
       location = "php_only";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-php";
@@ -2246,13 +2247,14 @@
     };
     pod = buildGrammar {
       language = "pod";
-      version = "0.0.0+rev=0bf8387";
+      version = "0.0.0+rev=4559a97";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-pod";
-        rev = "0bf8387987c21bf2f8ed41d2575a8f22b139687f";
-        hash = "sha256-yV2kVAxWxdyIJ3g2oivDc01SAQF0lc7UMT2sfv9lKzI=";
+        rev = "4559a9767eb15d757dce24107b840b137f673d33";
+        hash = "sha256-yTmPjiR5Gf2oAruRjQp3tiVze8UwksY6t4L8Dvuh00U=";
       };
+      generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-pod";
     };
     poe_filter = buildGrammar {
@@ -2279,12 +2281,12 @@
     };
     powershell = buildGrammar {
       language = "powershell";
-      version = "0.0.0+rev=b881dfb";
+      version = "0.0.0+rev=73800ec";
       src = fetchFromGitHub {
         owner = "airbus-cert";
         repo = "tree-sitter-powershell";
-        rev = "b881dfbe71a770ea37d434c80d3523091b81f6db";
-        hash = "sha256-UiMEB5yosBTP1amx5F0KAwlnnmsN5iGWng9gC4NjuoA=";
+        rev = "73800ecc8bddeee8f1079a5a2e0c13c3d00269bb";
+        hash = "sha256-76Rjkoh+qtmr4KCbsEEhx1VrVlGfOxywHRFKNA/XYhU=";
       };
       meta.homepage = "https://github.com/airbus-cert/tree-sitter-powershell";
     };
@@ -2361,12 +2363,12 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=eacb7f1";
+      version = "0.0.0+rev=d65a18c";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "eacb7f162e35a18a0dd8ce734f7e7baf2a8398ca";
-        hash = "sha256-er7YHlLWVkp56LLcMS4Sdo5zB4JokBdv14mCRl2KzhI=";
+        rev = "d65a18ce7c2242801f702770114ad08056c7f8c9";
+        hash = "sha256-bgrL4IK9sUB5tGoIBdNLGudbFf2OhQYdw0Ub1gM0NL0=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
     };
@@ -2508,12 +2510,12 @@
     };
     racket = buildGrammar {
       language = "racket";
-      version = "0.0.0+rev=56b5780";
+      version = "0.0.0+rev=54649be";
       src = fetchFromGitHub {
         owner = "6cdh";
         repo = "tree-sitter-racket";
-        rev = "56b57807f86aa4ddb14892572b318edd4bc90ebe";
-        hash = "sha256-YZvDzz4xcFFE/bLwT+rZb7trufNMQaCZ3o0uLrgv/E0=";
+        rev = "54649be8b939341d2d5410b594ab954fe8814bd0";
+        hash = "sha256-+pYy/WzjXqTBBxJRBbyFKGOdBd1WZ+AFr8oUWJWR/qU=";
       };
       meta.homepage = "https://github.com/6cdh/tree-sitter-racket";
     };
@@ -2728,12 +2730,12 @@
     };
     rust = buildGrammar {
       language = "rust";
-      version = "0.0.0+rev=261b202";
+      version = "0.0.0+rev=8a1ccae";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-rust";
-        rev = "261b20226c04ef601adbdf185a800512a5f66291";
-        hash = "sha256-i6OrbcHNkrsAW5cpYOI7r0F6xn94KZWB9ZJMUH+k2ds=";
+        rev = "8a1ccae7aaccdc11b04dbd803453e3e9cfd9159b";
+        hash = "sha256-nx7FiGQ2ybaq6YSuToQSQbH6Vj+JNWSXacuPumHGV/Q=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-rust";
     };
@@ -2761,12 +2763,12 @@
     };
     scheme = buildGrammar {
       language = "scheme";
-      version = "0.0.0+rev=8004e59";
+      version = "0.0.0+rev=c6cb7c7";
       src = fetchFromGitHub {
         owner = "6cdh";
         repo = "tree-sitter-scheme";
-        rev = "8004e59a1d17ca670aa34d09021c8499fdefaf61";
-        hash = "sha256-Y0aac+N3qD46zc+QnbCeUYKz4TUePZYqhH/NQI63OsQ=";
+        rev = "c6cb7c7d7a04b3f5d999c28e2e9c0c31b2d50ece";
+        hash = "sha256-aFonUd15PJkQmz5lDJthtd1rU+8OXNknHDlgqH2s+OA=";
       };
       meta.homepage = "https://github.com/6cdh/tree-sitter-scheme";
     };
@@ -3065,12 +3067,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=30e18c7";
+      version = "0.0.0+rev=8abb3e8";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "30e18c7b0210b33ffd6e8a7028e170a9dc90825b";
-        hash = "sha256-223uxZ8mqY3m5774voRThth2bEa3sM5GHkKLo6ewd7k=";
+        rev = "8abb3e8b33256d89127a35e87480736f74755ff9";
+        hash = "sha256-JztVY5/jb532lUV0ziEIW1auDsfKy7gZNDFHvjDIPLk=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3464,12 +3466,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=58114f3";
+      version = "0.0.0+rev=c2d9be3";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "58114f35d0865e348692256bfc5ae661fc1efb0c";
-        hash = "sha256-VnnBDxxirwGtPWI0YqRsC5CBEkfjP+DC+oUg97vkdos=";
+        rev = "c2d9be3d5ab7fb2cae8ad5ae604cd3606a4af0f2";
+        hash = "sha256-/bz7ab0XjLfHYEJDv71uLSbduInjDK06d3UQLdiiJ78=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };
