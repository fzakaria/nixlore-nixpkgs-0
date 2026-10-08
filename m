From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins: update on 2026-10-08
Date: Thu, 08 Oct 2026 20:02:18 +0000
Message-ID: <571852.patch.18ae0f8a8ee2@nixpkgs.nixlore.dev>
In-Reply-To: <571852@nixpkgs.nixlore.dev>
References: <571852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571852/commits/18ae0f8a8ee2850717083341c8546d4a69f85552
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 88 +++++++++----------
 .../editors/vim/plugins/overrides.nix         |  4 +-
 2 files changed, 46 insertions(+), 46 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 913c2b3c8d21..1b481db9db4e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-10-02";
+    version = "0-unstable-2026-10-07";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "d93ef1e8365950420ea3e706e82caf65dc9ff968";
-      hash = "sha256-bBOkCL0QRqqEEKM4BwcSk2/3ecDLCN/I2chVP9QWz2s=";
+      rev = "31626d9d0a95418bf12a8b3f0e8f9f42e73e1f35";
+      hash = "sha256-KnXZT8OAHOBnRqWJ8xMnFh+Y4v+YqnAInu2+6hgMqyw=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -3527,12 +3527,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-10-03";
+    version = "0.0.82-unstable-2026-10-07";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "8266f42a33f55da5688497d1ba28c39453ccc2a4";
-      hash = "sha256-/t9YUFEtlk9Fogf5Gu1PpcWZ7YlmcrFtZ9a6LWuofzM=";
+      rev = "9b05543cf78fc6aa45c26a4eeac86600615aacc4";
+      hash = "sha256-pQalC1x0QjO/Dcw9fKe+NFDMA7D4+oTVxc5dbPM6L1A=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4844,12 +4844,12 @@ final: prev: {
 
   demicolon-nvim = buildVimPlugin {
     pname = "demicolon.nvim";
-    version = "2.0-unstable-2026-09-16";
+    version = "2.0-unstable-2026-10-07";
     src = fetchFromGitHub {
       owner = "mawkler";
       repo = "demicolon.nvim";
-      rev = "d4bc516cc346202eb7f933b38e47534d41769f46";
-      hash = "sha256-N60NIspY5QspqvqfndU74jJDClm7uBL5VpKwnamuodM=";
+      rev = "abb72d7edeb48f3fc06f991dc67fd9efb354b957";
+      hash = "sha256-czt+MHopZ44/bxkyPmgPSB5S5eLF5VeQlolSrxlb9Pc=";
     };
     meta.homepage = "https://github.com/mawkler/demicolon.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5532,12 +5532,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-09-15";
+    version = "0-unstable-2026-10-06";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "df600029a54754d90ac35fe284b3921bb7bf1023";
-      hash = "sha256-1F1IXv3lNC7PP+fQESrQtx/7YTrMgl2SGRIAZzuxUQI=";
+      rev = "a129069375445150b239387b12151a3dad5da1d2";
+      hash = "sha256-WAPjRLPEc6FEhcDZdMPyMw0F/nFFt75s+UQhUPK7iFo=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5911,12 +5911,12 @@ final: prev: {
 
   fastaction-nvim = buildVimPlugin {
     pname = "fastaction.nvim";
-    version = "2.0.1-unstable-2025-08-25";
+    version = "2.0.1-unstable-2026-10-05";
     src = fetchFromGitHub {
       owner = "Chaitanyabsprip";
       repo = "fastaction.nvim";
-      rev = "b147d91727cb35be4f722f17e7d4ed5b4a5801d8";
-      hash = "sha256-va00sqM2Ap9faUXww5CpWJQyCixN9fIwh8p8oSLQMy8=";
+      rev = "3f0b6de0853fe47ba47339056332c431134155b9";
+      hash = "sha256-U0bKtR2f8ggFB956/4/emYUBT8UOVfP4pooVym3HPXg=";
     };
     meta.homepage = "https://github.com/Chaitanyabsprip/fastaction.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -9035,12 +9035,12 @@ final: prev: {
 
   lightline-vim = buildVimPlugin {
     pname = "lightline.vim";
-    version = "0-unstable-2026-10-04";
+    version = "0-unstable-2026-10-05";
     src = fetchFromGitHub {
       owner = "itchyny";
       repo = "lightline.vim";
-      rev = "671007c675eca49a2c5e449fc9da998137d4e500";
-      hash = "sha256-0LNJtZK5vPxNqg5SsQrNj5cXhZQsH6qp4vR+QOceNi0=";
+      rev = "255f61db1a4cc36ee11eb479261d6bc471ed0819";
+      hash = "sha256-G3VLI8BQ1wVw1qkuiT72RrvDMSZ4v2Xhn5lgSLdD1IU=";
     };
     meta.homepage = "https://github.com/itchyny/lightline.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11261,12 +11261,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-10-04";
+    version = "1.4.0-unstable-2026-10-06";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "12ef0eb921cc1a4d7091a6ce67ad76269aa2fb4b";
-      hash = "sha256-hiGjaZ1IBJjiLg0tPXqN51H4DQVEPuN8lhnnTYchUug=";
+      rev = "75937745a588627bb4c05872574bc42cfd438048";
+      hash = "sha256-Nhh/wNEdB50LRqjITDjPQN8BBtGEjjcNsHZC36UVB2g=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -13371,11 +13371,11 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "05-unstable-2026-08-25";
+    version = "05-unstable-2026-10-07";
     src = fetchgit {
       url = "https://codeberg.org/mfussenegger/nvim-lint/";
-      rev = "3d55c8f67c6ae5c15e1042571e107c7a3d5c5f4e";
-      hash = "sha256-IcV2QgxhGpTs7xTzLMOrqGuFdAaSuC96HQ3cu8+fTFY=";
+      rev = "f6230a5c06ba59e6059c14637f1dbe29a7978b9b";
+      hash = "sha256-0efsCxMeYu1Wp/lhWFV1MWTRsa9aW25YQIU1rccezBM=";
     };
     meta.homepage = "https://codeberg.org/mfussenegger/nvim-lint/";
     meta.license = unfree;
@@ -14840,12 +14840,12 @@ final: prev: {
 
   outline-nvim = buildVimPlugin {
     pname = "outline.nvim";
-    version = "1.2.0-unstable-2026-05-29";
+    version = "1.2.0-unstable-2026-10-07";
     src = fetchFromGitHub {
       owner = "hedyhli";
       repo = "outline.nvim";
-      rev = "2a132953b944561d45b52e4541ebfff71934a742";
-      hash = "sha256-4kvDnzLYFDDqcnpPWuNv3uXKDOHZjFLFTYtRGmP7rsc=";
+      rev = "b8016e8d41dd34f45ce16efdb8f27c8f4ff8bc8e";
+      hash = "sha256-MnJQWmg5/hSIR8le+mrgmAAT7l4UKpZP4Ca6s78Jr0g=";
     };
     meta.homepage = "https://github.com/hedyhli/outline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18432,12 +18432,12 @@ final: prev: {
 
   toggable-term-nvim = buildVimPlugin {
     pname = "toggable-term-nvim";
-    version = "0-unstable-2026-10-04";
+    version = "0-unstable-2026-10-05";
     src = fetchFromGitHub {
       owner = "sergioia-dev";
       repo = "toggable-term-nvim";
-      rev = "c61ddbcad7484b1306d643bd2a41699fbf0239d6";
-      hash = "sha256-ellFepBoskQ6iIV5lU7OSSyD7StOHsUgQFRoG+wbNDE=";
+      rev = "713633355ced060f5337e6ce5271db67367bbf16";
+      hash = "sha256-Bs3elJzzzi1WiqwP0TnXEkUdwjizO2OckaNBTX6iGRM=";
     };
     meta.homepage = "https://github.com/sergioia-dev/toggable-term-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19209,8 +19209,8 @@ final: prev: {
     src = fetchFromGitHub {
       owner = "konfekt";
       repo = "vim-DetectSpellLang";
-      rev = "70e380024798190c5459b2e3aa23a830026ac168";
-      hash = "sha256-E9FwITIP/9i/aGMOu7t6fBMSeX+KB3imIn8W91JZ5L4=";
+      rev = "638a3d4e655e398cf9e28d6619ad81cbbd36448f";
+      hash = "sha256-IQLXvlzJUEBJdUB+rGHfEMhFIwQwv3nDuK//MjCipoo=";
     };
     meta.homepage = "https://github.com/konfekt/vim-DetectSpellLang/";
     meta.license = unfree;
@@ -19597,12 +19597,12 @@ final: prev: {
 
   vim-agda = buildVimPlugin {
     pname = "vim-agda";
-    version = "2022-09-16-unstable-2024-05-17";
+    version = "2022-09-16-unstable-2026-10-05";
     src = fetchFromGitHub {
       owner = "msuperdock";
       repo = "vim-agda";
-      rev = "884cd77ade0170fed10c8179e4b2f5d0760d38a2";
-      hash = "sha256-XFdyVtRxQGTtDGIa2ai0YKzoRnyGXwPitZo2bDw5SNg=";
+      rev = "ca010c2d75881085ba1dd75631b7cb7af287e3f6";
+      hash = "sha256-A28qelzxw8cRLJzQidLW3mTanc9Qv9mJvHZSg80Lchg=";
     };
     meta.homepage = "https://github.com/msuperdock/vim-agda/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24107,12 +24107,12 @@ final: prev: {
 
   vim-signify = buildVimPlugin {
     pname = "vim-signify";
-    version = "1.9-unstable-2026-03-12";
+    version = "1.9-unstable-2026-10-06";
     src = fetchFromGitHub {
       owner = "mhinz";
       repo = "vim-signify";
-      rev = "3b5ae37eb2b77c3ae58d60dfdc3fc30258078663";
-      hash = "sha256-xq8YiTfVVx0V1HicsAt99IgptKI799i6+bKy4gSGXY8=";
+      rev = "e7557022f94270e887cbb391a746c1818e570d7f";
+      hash = "sha256-2XpsqDJcbH63ZIeRGLipExquw8fIIdw4civn7angsIQ=";
     };
     meta.homepage = "https://github.com/mhinz/vim-signify/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26248,12 +26248,12 @@ final: prev: {
 
   yanky-nvim = buildVimPlugin {
     pname = "yanky.nvim";
-    version = "2.0.0-unstable-2026-09-21";
+    version = "2.0.0-unstable-2026-10-06";
     src = fetchFromGitHub {
       owner = "gbprod";
       repo = "yanky.nvim";
-      rev = "4b4ddd196526fd3d6fd091d931810f9743e936d3";
-      hash = "sha256-UcW2WSMz21gfE6u0ZNYsFhHipbwxK5XxTjg+ZtginEE=";
+      rev = "adcabd8512bead30184916fa9277e73c021ef099";
+      hash = "sha256-gKyzf7r6ryG8YSEQuy0usvG0wc1Er5KGw9lUlCi0JkU=";
     };
     meta.homepage = "https://github.com/gbprod/yanky.nvim/";
     meta.license = getLicenseFromSpdxId "WTFPL";
@@ -26262,12 +26262,12 @@ final: prev: {
 
   yats-vim = buildVimPlugin {
     pname = "yats.vim";
-    version = "0-unstable-2026-09-29";
+    version = "0-unstable-2026-10-06";
     src = fetchFromGitHub {
       owner = "HerringtonDarkholme";
       repo = "yats.vim";
-      rev = "a7ad1651c02460d29e3e2648ce939e51bc8673b3";
-      hash = "sha256-j18YDHj/x/kpcH2vEU4loXGtbKTRU6KpC8/lvq1Cnw0=";
+      rev = "b8cbca1e5e7bda07c849c193ebd10a68bf0c4396";
+      hash = "sha256-hLul7Aabunp6sQ/VD0hn8k+PjCo/Ty/F2VeHwUV8+JE=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index f0f18dd7824f..2d7db76b1f32 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4979,8 +4979,8 @@ assertNoAdditions {
 
   vim-agda = super.vim-agda.overrideAttrs {
     preFixup = ''
-      substituteInPlace "$out"/autoload/agda.vim \
-        --replace-fail "jobstart(['agda'" "jobstart(['${agda}/bin/agda'"
+      substituteInPlace "$out"/ftplugin/agda.vim \
+        --replace-fail "let g:agda_executable = 'agda'" "let g:agda_executable = '${agda}/bin/agda'"
     '';
   };
 
