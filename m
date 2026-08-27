From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins: update on 2026-08-27
Date: Thu, 27 Aug 2026 09:56:07 +0000
Message-ID: <556993.patch.71bf21787774@nixpkgs.nixlore.dev>
In-Reply-To: <556993@nixpkgs.nixlore.dev>
References: <556993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556993/commits/71bf21787774b84b61d268d72b280803905f5753
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update 20 plugins to current unstable revisions.
---
 .../editors/vim/plugins/generated.nix         | 118 +++++++++---------
 1 file changed, 59 insertions(+), 59 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4093e6268d7f..0eb311b549fe 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-08-20";
+    version = "0-unstable-2026-08-27";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "73e89eb3e536a4dd8f991c963bd37189520c9919";
-      hash = "sha256-64QPVE298/XHx+UZeuvh5GndxiLgzWn1WfLJLBeZJKQ=";
+      rev = "77d734dac7aa4f64a5b6b1062052be8f5aa7ff2f";
+      hash = "sha256-u5mWUlrrvz2FcmD8n8ufjzSGq8JFzj+i75rpKvNJtkc=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -925,12 +925,12 @@ final: prev: {
 
   alpha-nvim = buildVimPlugin {
     pname = "alpha-nvim";
-    version = "0-unstable-2026-04-17";
+    version = "0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "goolord";
       repo = "alpha-nvim";
-      rev = "6c6a89d5b068b5251c8bdf0dd57bb921bcfeeb09";
-      hash = "sha256-g0uhWP8OREJifcjLjNAK43lNmtWXVIEUwTORfLuX1RQ=";
+      rev = "4ba26e41990c11620c96c0e1cff20eab65efde4a";
+      hash = "sha256-V3yRPTpaf2WgC+CZsqw8TsvgjuwY+S23EzID8dxfMjg=";
     };
     meta.homepage = "https://github.com/goolord/alpha-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -1135,12 +1135,12 @@ final: prev: {
 
   async-nvim = buildVimPlugin {
     pname = "async.nvim";
-    version = "0-unstable-2026-08-17";
+    version = "0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "lewis6991";
       repo = "async.nvim";
-      rev = "99aed904ae1253c27fac60b862b6d73ef1380e54";
-      hash = "sha256-YiWQLDofI25pTuNMhMH1WDVwNmxfTptvzMvS5VkDHyo=";
+      rev = "10a16178cdace61d3416a5652121ba70a2e4103c";
+      hash = "sha256-/D4ndwW4Pc/6o6fiMOCHhEqF+NDAZVVQySzdrb9STOM=";
     };
     meta.homepage = "https://github.com/lewis6991/async.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -1191,12 +1191,12 @@ final: prev: {
 
   asyncomplete-lsp-vim = buildVimPlugin {
     pname = "asyncomplete-lsp.vim";
-    version = "0-unstable-2026-01-09";
+    version = "0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "prabirshrestha";
       repo = "asyncomplete-lsp.vim";
-      rev = "da23f4418a6301feac7b99e1728fb79acb243d69";
-      hash = "sha256-Q6hmu5VtO0DaFhxt30aQunStaYidEoaKqPSU2SBYqfI=";
+      rev = "7cf65e7661a6047f02bd1848ad30581d040896e5";
+      hash = "sha256-EwRkxP37vDs+0yXTjVQJh4mwmmSA+yUj1QcCxngD/yQ=";
     };
     meta.homepage = "https://github.com/prabirshrestha/asyncomplete-lsp.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3499,12 +3499,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-08-23";
+    version = "0.0.82-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "95073dab304d4c35fd468c0eb57f4bfe25bf8eda";
-      hash = "sha256-9Z55Npuz64nUJoPXLH+FAD3litfXq8+Oahvd7GT9hus=";
+      rev = "b45989047af149714636e9710280b4b69a4dc033";
+      hash = "sha256-EzKr27sE7RVWX1SFyio8TFK1mNckV19rvZne1by2IQE=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4214,12 +4214,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-08-23";
+    version = "0-unstable-2026-08-27";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "f8ca1cde7fd7027a3ad5609295fc61931e987ea5";
-      hash = "sha256-CfBmu8Q8x6iW1kliLId45kps/RjxNnCeNigGIMW60Z4=";
+      rev = "a4b9a9b506fe5cb4dbb0877a20be883584869fb3";
+      hash = "sha256-I+tT807cj8B8OSSmLnlQdpDZVqQ38hQg2ccuGskWCIs=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -6753,11 +6753,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-07-03";
+    version = "1.1.0-unstable-2026-08-24";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "ca4971d02c3114d6f5e94b1d0bf460faccbf7f5e";
-      hash = "sha256-i64MIJqWf3BVJPEf5dpzU5nvnTNXjqn4c8SuQ6Pkct4=";
+      rev = "0cc64de832d79da7f2a53b111d7209a726fc33c8";
+      hash = "sha256-3YeU4TJ01pp70nm8Xl4xp07mADIZu1maNmbogbLl+Mw=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -8755,11 +8755,11 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "0-unstable-2026-08-21";
+    version = "0-unstable-2026-08-25";
     src = fetchgit {
       url = "https://codeberg.org/andyg/leap.nvim/";
-      rev = "7884f9455e5bf07bd11a3dcd9f961095a966a5d7";
-      hash = "sha256-SwzjzwlGmFyV+iHprqrpbnLWVxgA8w5a8uJvbSu00d0=";
+      rev = "5db34d1a302ef18bc819dc8a38011abe29dae229";
+      hash = "sha256-sYzo66Gwv+cyou7LhnPrFlqSGylOHg49YYUyjQBaRh4=";
     };
     meta.homepage = "https://codeberg.org/andyg/leap.nvim/";
     meta.license = unfree;
@@ -13009,12 +13009,12 @@ final: prev: {
 
   nvim-highlite = buildVimPlugin {
     pname = "nvim-highlite";
-    version = "4.22.0-unstable-2026-06-17";
+    version = "4.22.0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "Iron-E";
       repo = "nvim-highlite";
-      rev = "3281bea1080d85f0a878793c0b7b962b9da1c7fd";
-      hash = "sha256-bq4tUf1SLXEgw9p3BrXryreJM89Fe+OG4TyPo9TE1oU=";
+      rev = "fcbe9e854fd253ab1c9d6dafe722b361384a158e";
+      hash = "sha256-78WDkVT0P1vFYdHM3kHDee+sNFNXdGzp2x59Dm3bgOU=";
     };
     meta.homepage = "https://github.com/Iron-E/nvim-highlite/";
     meta.license = unfree;
@@ -13273,11 +13273,11 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "05-unstable-2026-08-20";
+    version = "05-unstable-2026-08-25";
     src = fetchgit {
       url = "https://codeberg.org/mfussenegger/nvim-lint/";
-      rev = "0370fe965697aa8f04252a1562441bdc13723cd1";
-      hash = "sha256-MhQOZe4/FxcZUudadSRl7tfyxE8lazUq7RekhJT28rE=";
+      rev = "3d55c8f67c6ae5c15e1042571e107c7a3d5c5f4e";
+      hash = "sha256-IcV2QgxhGpTs7xTzLMOrqGuFdAaSuC96HQ3cu8+fTFY=";
     };
     meta.homepage = "https://codeberg.org/mfussenegger/nvim-lint/";
     meta.license = unfree;
@@ -14771,12 +14771,12 @@ final: prev: {
 
   package-info-nvim = buildVimPlugin {
     pname = "package-info.nvim";
-    version = "2.0-unstable-2026-08-17";
+    version = "2.0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "vuki656";
       repo = "package-info.nvim";
-      rev = "febe21a4de78e4bdc811fb6d4e16a0d008145db0";
-      hash = "sha256-y0Ij8ImOIU9pHHiuJR1SS7Pc1/bEB8pyggT/pFvLooI=";
+      rev = "e2469495215f576771b4567786b3c5709e98d87a";
+      hash = "sha256-QbZFJaGKlqjJ1FLmWvT5/epXlmk9N/7nLawNSweqZ6k=";
     };
     meta.homepage = "https://github.com/vuki656/package-info.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -14869,12 +14869,12 @@ final: prev: {
 
   papercolor-theme-slim = buildVimPlugin {
     pname = "papercolor-theme-slim";
-    version = "1.0.0-unstable-2026-01-16";
+    version = "1.0.0-unstable-2026-08-26";
     src = fetchFromGitHub {
       owner = "pappasam";
       repo = "papercolor-theme-slim";
-      rev = "1b923dae2cea6ccb6578475abf947bb3cd9fb202";
-      hash = "sha256-aQhqJthjUBLXESbtPZBpBZoQpRGTpKldL8uEqa+uHpk=";
+      rev = "28a1cf810091fd9d903caf4473327afca7418c33";
+      hash = "sha256-IF73Ck0MjZvbElSfZhJgFTkjZnBzRxSis3F7PrV2l9k=";
     };
     meta.homepage = "https://github.com/pappasam/papercolor-theme-slim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16597,8 +16597,8 @@ final: prev: {
     src = fetchFromGitHub {
       owner = "craftzdog";
       repo = "solarized-osaka.nvim";
-      rev = "476f0e7725598b752a673d7d6a6e9776bde4f6fe";
-      hash = "sha256-bdxQqayM8uhr9v1jJmjAEnC6NW8wrjNfwl71gLU4CCg=";
+      rev = "a21176efde15fab21fabda0bf2ba123ed6d7332d";
+      hash = "sha256-6saRlQ0xrJXe37HZSodqG63A4v+OQISL0hhnvPanVdo=";
     };
     meta.homepage = "https://github.com/craftzdog/solarized-osaka.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -18462,12 +18462,12 @@ final: prev: {
 
   treewalker-nvim = buildVimPlugin {
     pname = "treewalker.nvim";
-    version = "0-unstable-2026-08-19";
+    version = "0-unstable-2026-08-24";
     src = fetchFromGitHub {
       owner = "aaronik";
       repo = "treewalker.nvim";
-      rev = "5ba91123699e8c43c1e7cf85c2313326a3a37f6f";
-      hash = "sha256-u0Uu1kdVAkP4aUAq05rvI/EqLq4QsijQYsHXiS2H/9E=";
+      rev = "c6c37b912e84d0522fa585ce83da93b0fd53563b";
+      hash = "sha256-r0a737dWXDtSqC7qO2WCU2ymSIS1YymuQcAcvJvzAwc=";
     };
     meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -21026,12 +21026,12 @@ final: prev: {
 
   vim-floaterm = buildVimPlugin {
     pname = "vim-floaterm";
-    version = "0-unstable-2026-08-23";
+    version = "0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "voldikss";
       repo = "vim-floaterm";
-      rev = "0e8e95f7be74b900bc7d3bc54d9b65211b264ace";
-      hash = "sha256-1aITnfEL8Ea8E5/QNqrGrQJbMJD3kGyiIsI+/zbgbo8=";
+      rev = "b6cb65ef9c8db5c16c3f9ba10959989f2db10575";
+      hash = "sha256-6UuWI4kTKf8HHuZoiIGx5hRM7KTaDTaYhHE7p9Ta46I=";
     };
     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -21446,12 +21446,12 @@ final: prev: {
 
   vim-habamax = buildVimPlugin {
     pname = "vim-habamax";
-    version = "0-unstable-2026-08-19";
+    version = "0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "habamax";
       repo = "vim-habamax";
-      rev = "46028751872d68419f925e5e2baf41643f0b86a4";
-      hash = "sha256-lDJKBAV2a7J2kh35qiJ6V7bdlp6EmGUiL8RqIdLbqcA=";
+      rev = "0639853b1934c97fbd10b29868bcff9ba9db64f2";
+      hash = "sha256-o+87YFCEDSwqdgpi5pT8iBmfOHum5EKDjROtV0YLemg=";
     };
     meta.homepage = "https://github.com/habamax/vim-habamax/";
     meta.license = unfree;
@@ -21769,12 +21769,12 @@ final: prev: {
 
   vim-illuminate = buildVimPlugin {
     pname = "vim-illuminate";
-    version = "0-unstable-2026-07-11";
+    version = "0-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "vim-illuminate";
-      rev = "91313e598ca62e110bc71535c49069b66b9883c9";
-      hash = "sha256-3HM1aqFasEWXHaLQbJnax6Spw71TVd23BjsmH8jdTtQ=";
+      rev = "1cc33d347c574c3bd21a4852fc9ffed677c1c58c";
+      hash = "sha256-OezN45HvyZ711ovFw6f2CgvH+4QcUywc2ZsabIhNi6s=";
     };
     meta.homepage = "https://github.com/RRethy/vim-illuminate/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -22428,12 +22428,12 @@ final: prev: {
 
   vim-lsp-settings = buildVimPlugin {
     pname = "vim-lsp-settings";
-    version = "0.0.1-unstable-2026-07-25";
+    version = "0.0.1-unstable-2026-08-25";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "vim-lsp-settings";
-      rev = "b0c9bacfe98ff6bc4c5f6b0fffdc085d252387e0";
-      hash = "sha256-m+JEeqIPkGXzeP4mWLf9BA72siX0tOWMbLjgBDe/HNE=";
+      rev = "c10b5a08be5e91379cc46550ef39ec963a81e9dc";
+      hash = "sha256-FqPmvfEf8i9HQbpod1ut5kUkcXxBNoafEEsTsL5BGvg=";
     };
     meta.homepage = "https://github.com/mattn/vim-lsp-settings/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24233,12 +24233,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2026-08-06";
+    version = "0.5.2-unstable-2026-08-27";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "6e6518fcbfad7ce944ee0f2a4b40bd7db84c6502";
-      hash = "sha256-l3Un1N5SebxtHC0tNhMSoA2EdmOTOVxP/KWk6wh8iBo=";
+      rev = "bf305f3e4f84f64021939b23b306ddafd239fb41";
+      hash = "sha256-yI5f3Vzv3oqZgiwzV4zAUMJBvT2Ht9hi6iWUSmB581Q=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26334,12 +26334,12 @@ final: prev: {
 
   zotcite = buildVimPlugin {
     pname = "zotcite";
-    version = "0.7-unstable-2026-08-22";
+    version = "0.7-unstable-2026-08-24";
     src = fetchFromGitHub {
       owner = "jalvesaq";
       repo = "zotcite";
-      rev = "04942208ff371972ddcd9089b6c50b6941b956e4";
-      hash = "sha256-UIdLbcchrf9dfRn6Xoo+VhLnSGBQiGWfEylCVRzMNNA=";
+      rev = "282bd8963218f840d7286ce6874bafc7c6b4b535";
+      hash = "sha256-qR2/SLTUw4Mc2KpdPbkPETuvxKpOg6N3Qu3XgrNy48k=";
     };
     meta.homepage = "https://github.com/jalvesaq/zotcite/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
