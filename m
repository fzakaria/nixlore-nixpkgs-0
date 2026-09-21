From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 21 Sep 2026 10:51:30 +0000
Message-ID: <565497.patch.69dbaee1c781@nixpkgs.nixlore.dev>
In-Reply-To: <565497@nixpkgs.nixlore.dev>
References: <565497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565497/commits/69dbaee1c781f3103aa371ffcb025ecbef8cbe6b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 108 +++++++++---------
 1 file changed, 54 insertions(+), 54 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 53f4ab24965b..b9f7aebd0bc1 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -224,12 +224,12 @@
     };
     bpftrace = buildGrammar {
       language = "bpftrace";
-      version = "0.0.0+rev=ce507ff";
+      version = "0.0.0+rev=8269e49";
       src = fetchFromGitHub {
         owner = "sgruszka";
         repo = "tree-sitter-bpftrace";
-        rev = "ce507ff578efa222c694bb05399c76b3a8590454";
-        hash = "sha256-oF18plD9mjvalP+TLKh1r0L4zWmfRRwYn2RI7UdTcfY=";
+        rev = "8269e497af01ef26edea3283bc21ed71ada61f44";
+        hash = "sha256-ZaRyPsZ1JPmsGahSS2WYbRoiGWSM9psN1O5JrsBgH3U=";
       };
       meta.homepage = "https://github.com/sgruszka/tree-sitter-bpftrace";
     };
@@ -257,12 +257,12 @@
     };
     c3 = buildGrammar {
       language = "c3";
-      version = "0.0.0+rev=56d7388";
+      version = "0.0.0+rev=e4d3418";
       src = fetchFromGitHub {
         owner = "c3lang";
         repo = "tree-sitter-c3";
-        rev = "56d73880751a3f442296d7042e7f0a3d21967238";
-        hash = "sha256-zwzQpW1X86pdjE33UZUbyI+8LwoUVo8jprNfELGnn64=";
+        rev = "e4d3418873ff9f36c71474b5b08c204289f46fb0";
+        hash = "sha256-wakeoXv/42fy7F7beYGNvqMANpzpC3jOsv6kK5NY+4Q=";
       };
       meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
     };
@@ -345,12 +345,12 @@
     };
     cmake = buildGrammar {
       language = "cmake";
-      version = "0.0.0+rev=ca627bb";
+      version = "0.0.0+rev=58993af";
       src = fetchFromGitHub {
         owner = "uyha";
         repo = "tree-sitter-cmake";
-        rev = "ca627bb5828616b6246aafdc3c3222789e728e37";
-        hash = "sha256-tLC3WHEQS2GqUr+5Q884fc+tDCTxx6Jxg83T9wPlHw4=";
+        rev = "58993af75218bc99a1f5a04c832a5937e7c422cb";
+        hash = "sha256-zfdjVYSiLoYH/Xj+kT8CdKNQ7f96UptG7Yy/4IxVkfQ=";
       };
       meta.homepage = "https://github.com/uyha/tree-sitter-cmake";
     };
@@ -411,12 +411,12 @@
     };
     cpp = buildGrammar {
       language = "cpp";
-      version = "0.0.0+rev=8b5b49e";
+      version = "0.0.0+rev=c009222";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-cpp";
-        rev = "8b5b49eb196bec7040441bee33b2c9a4838d6967";
-        hash = "sha256-x3gDJ7/lukdOwfRFKrHZqV2zZ3Buqel5GcfbFnxStLU=";
+        rev = "c009222808634c1014f82438d4883753516a2c24";
+        hash = "sha256-SYAs+SgXB+gBpdmyW1r6rZUalZUz45fwE+zbHk1EIFk=";
       };
       passthru.requires = [
         "c"
@@ -451,12 +451,12 @@
     };
     cuda = buildGrammar {
       language = "cuda";
-      version = "0.0.0+rev=fbafd28";
+      version = "0.0.0+rev=d58080a";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-cuda";
-        rev = "fbafd28773ef10cb498771e642575b47fb15abe9";
-        hash = "sha256-P/G0vUIP1YegpJkrZq8lDo0yy1NDInfJl8WsuRThOiM=";
+        rev = "d58080a327756e4d1d16ec329ba7cb2048f6c6cd";
+        hash = "sha256-s2qrZx5fEu/I6xE2paX/Nlmgvo6T27qqvy1cI8iznAA=";
       };
       passthru.requires = [
         "cpp"
@@ -731,12 +731,12 @@
     };
     enforce = buildGrammar {
       language = "enforce";
-      version = "0.0.0+rev=d222ea5";
+      version = "0.0.0+rev=f6daecc";
       src = fetchFromGitHub {
         owner = "simonvic";
         repo = "tree-sitter-enforce";
-        rev = "d222ea5d2f047e67a16234237cfc1c8489aac2fb";
-        hash = "sha256-fwcD9Y/4j0S5M0gW9tdMgNZfpkLIV4IMyhQThLij4XY=";
+        rev = "f6daeccf744141c13b4a94c39d7de22307173735";
+        hash = "sha256-3Gsqh0JlorY/+RB8Fh/fdT9qHVaw/vV+meiEe7XbhJo=";
       };
       meta.homepage = "https://github.com/simonvic/tree-sitter-enforce";
     };
@@ -841,12 +841,12 @@
     };
     fortran = buildGrammar {
       language = "fortran";
-      version = "0.0.0+rev=7edacd2";
+      version = "0.0.0+rev=2bc0220";
       src = fetchFromGitHub {
         owner = "stadelmanma";
         repo = "tree-sitter-fortran";
-        rev = "7edacd2b21aa80057d9725384a1304a1c758e0f8";
-        hash = "sha256-KWIAKJBV9qrNviLKbGkIyznHEMeO0tC/Pa1maRVINRM=";
+        rev = "2bc0220f34ca660ec9571c54ea57ed5363338de1";
+        hash = "sha256-tkR/1Tj7jrH4XuJaWsH8joWU7XGptq2n4BJ38MCieCs=";
       };
       meta.homepage = "https://github.com/stadelmanma/tree-sitter-fortran";
     };
@@ -863,12 +863,12 @@
     };
     fsharp = buildGrammar {
       language = "fsharp";
-      version = "0.0.0+rev=0d3ccbb";
+      version = "0.0.0+rev=aefd0c8";
       src = fetchFromGitHub {
         owner = "ionide";
         repo = "tree-sitter-fsharp";
-        rev = "0d3ccbb0573e29364cf91f7e68ed1fb2ae8a2b6f";
-        hash = "sha256-BPQEA59NZZeRO5JFmHZKCQGCRv5g4lc7e42eqqubQ5c=";
+        rev = "aefd0c8741bdf3aeb827a228aa4a996a6536697e";
+        hash = "sha256-mFZaHFq1hdJfCKfxgmiHwX1BXYl0r46ncZ6dDPo2aII=";
       };
       location = "fsharp";
       meta.homepage = "https://github.com/ionide/tree-sitter-fsharp";
@@ -988,12 +988,12 @@
     };
     gleam = buildGrammar {
       language = "gleam";
-      version = "0.0.0+rev=cefbd68";
+      version = "0.0.0+rev=fa6d0d9";
       src = fetchFromGitHub {
         owner = "gleam-lang";
         repo = "tree-sitter-gleam";
-        rev = "cefbd6863983b4df3214b7934bde5e9ca63d5b7f";
-        hash = "sha256-j5FFZ/2HsCfMuJpDHJZ2pfYaFU6Rc3BjUrSeOi/89ZM=";
+        rev = "fa6d0d94804f1b342e175865a3dbeb316ee5115e";
+        hash = "sha256-+mxt18HnVAzXhk1rjHe4R1YQDPm1esTS43TzSQxoxyg=";
       };
       meta.homepage = "https://github.com/gleam-lang/tree-sitter-gleam";
     };
@@ -1931,12 +1931,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=08c51d8";
+      version = "0.0.0+rev=eb0541b";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "08c51d88284ada36a5c2847ebeb94297f032adec";
-        hash = "sha256-hILmftmejmVRvl5xvNNFJZQ5ZOff2q70zFz4GhSCkmA=";
+        rev = "eb0541bba21c4ebb3661f02332d1f087d72dbc7c";
+        hash = "sha256-QQeii7jaaM0CtrFau50zMFkTsAxI4LhZRinvFYuy1ew=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2012,12 +2012,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=5a64e75";
+      version = "0.0.0+rev=17f290c";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "5a64e75fc1ee54f9e14e3a23918e057d43b2de2b";
-        hash = "sha256-gwiOJzi+t3g4PXmh+i6P/k0DLqY/ALjJr1wCb0FpbDA=";
+        rev = "17f290c8b5104d9aba8a1ba7383a2ca83c3d14c4";
+        hash = "sha256-yWbf/Ms5y3x7qhpu2aGjX0R76Rzg3UH3nehHft2K87w=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2034,12 +2034,12 @@
     };
     nu = buildGrammar {
       language = "nu";
-      version = "0.0.0+rev=64613ef";
+      version = "0.0.0+rev=4f577aa";
       src = fetchFromGitHub {
         owner = "nushell";
         repo = "tree-sitter-nu";
-        rev = "64613ef22f4116862d7997939c8d1794ceb1f856";
-        hash = "sha256-wHgmE4cJs3Kj55wNLAUdvuw3jllzXbjlN2cUrI58yHs=";
+        rev = "4f577aaa735154f934594b598a69ed7b1b707cf6";
+        hash = "sha256-kORiz85hud0dCGW+k/qEBew+4493a6Ij8qrT5+mFoGE=";
       };
       meta.homepage = "https://github.com/nushell/tree-sitter-nu";
     };
@@ -2070,24 +2070,24 @@
     };
     ocaml = buildGrammar {
       language = "ocaml";
-      version = "0.0.0+rev=a4ce49a";
+      version = "0.0.0+rev=e3c9cf3";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "a4ce49a6c17e88e7ca8350cfb666749d9a5c6630";
-        hash = "sha256-5W/odYc2B+0rFN1vngCBj2v8octd5qH4TiVlrtTv3cQ=";
+        rev = "e3c9cf368f68bffd2f81188229aefa7b434eda65";
+        hash = "sha256-l2MTyECFscDh79fcCrz7WrJFok9WrXI2LgL+1Sc/pwk=";
       };
       location = "grammars/ocaml";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-ocaml";
     };
     ocaml_interface = buildGrammar {
       language = "ocaml_interface";
-      version = "0.0.0+rev=a4ce49a";
+      version = "0.0.0+rev=e3c9cf3";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "a4ce49a6c17e88e7ca8350cfb666749d9a5c6630";
-        hash = "sha256-5W/odYc2B+0rFN1vngCBj2v8octd5qH4TiVlrtTv3cQ=";
+        rev = "e3c9cf368f68bffd2f81188229aefa7b434eda65";
+        hash = "sha256-l2MTyECFscDh79fcCrz7WrJFok9WrXI2LgL+1Sc/pwk=";
       };
       location = "grammars/interface";
       passthru.requires = [
@@ -2214,12 +2214,12 @@
     };
     pkl = buildGrammar {
       language = "pkl";
-      version = "0.0.0+rev=65f4483";
+      version = "0.0.0+rev=9eaf196";
       src = fetchFromGitHub {
         owner = "apple";
         repo = "tree-sitter-pkl";
-        rev = "65f4483b9e8a5960a4d8948421ef3a8992013517";
-        hash = "sha256-+SjtOZBSaVrH2FdWmc+ciG8c/TNT6G3XEalYy3F+SQ8=";
+        rev = "9eaf196bb1cb9ce862036ed28b188ab6664a2492";
+        hash = "sha256-BG7BLzUOepbhkCI30iCwpw126R7upNDX3wDWp+dvtvs=";
       };
       meta.homepage = "https://github.com/apple/tree-sitter-pkl";
     };
@@ -2907,12 +2907,12 @@
     };
     sql = buildGrammar {
       language = "sql";
-      version = "0.0.0+rev=593a5ec";
+      version = "0.0.0+rev=39fdb00";
       src = fetchFromGitHub {
         owner = "derekstride";
         repo = "tree-sitter-sql";
-        rev = "593a5ecc5dc3889890d8b24ba8fa7487ee01bfe5";
-        hash = "sha256-b7MtDuyESBiKkH/60KwMdXoQ44ox/ia9ihYtcYMDB4s=";
+        rev = "39fdb006403747241244326e8af3b3e96b85381c";
+        hash = "sha256-O8STRLlJLvIBzNvLKaCJyoqVVWCO0Vgw/nhDmE0Z+Mo=";
       };
       meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
     };
@@ -3063,12 +3063,12 @@
     };
     systemverilog = buildGrammar {
       language = "systemverilog";
-      version = "0.0.0+rev=4e7525a";
+      version = "0.0.0+rev=3390da8";
       src = fetchFromGitHub {
         owner = "gmlarumbe";
         repo = "tree-sitter-systemverilog";
-        rev = "4e7525a777290e341b8a5ad880bd20bb4f291845";
-        hash = "sha256-bxjxCcdeEwUwlvIPs5CFSNT9m4mkv4qRroZrKbS2gIQ=";
+        rev = "3390da8c76a976b6f47d19667accc43e81a1483b";
+        hash = "sha256-ukebcwVJvMsGi91NDF1VZMJZufSzTZqsDapZzf33V20=";
       };
       meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
     };
@@ -3417,12 +3417,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=a88fb78";
+      version = "0.0.0+rev=9be8e45";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "a88fb782d4ec5ffe9303c32d6e86009e7e94a04a";
-        hash = "sha256-75Xg2B48S7okhS9jKCTRZYdshSjLWVB6EXRFeuNHRuk=";
+        rev = "9be8e45c3ae7e7a4373a943a5c81ff92ce3656f8";
+        hash = "sha256-TU1dnMty8+OD24993bb7PB2M0RuzvKElWk4IkTCwGeg=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };
