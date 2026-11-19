From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vimPlugins: update on 2026-11-19
Date: Thu, 19 Nov 2026 10:36:22 +0000
Message-ID: <590331.patch.6950c4b8ef85@nixpkgs.nixlore.dev>
In-Reply-To: <590331@nixpkgs.nixlore.dev>
References: <590331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590331/commits/6950c4b8ef85af0d6c785b29067de28d049b1150
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 138 +++++++++---------
 1 file changed, 69 insertions(+), 69 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 73ae270c1ab8..4f8756e0fd26 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-11-14";
+    version = "0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "e8c3d2225d6bf5e2cbe414952c247d7a3411849b";
-      hash = "sha256-nfOcCSP3TOwLJg1W+A1WD7z05DsDnNwPWEgYf7H/Hfg=";
+      rev = "a0479e8a6d5d3471899d2be630fd207f4804dc7d";
+      hash = "sha256-6MlDrQb3PPWpNcJiTlL8Z1PSdD6Y+BBg6qdJ2wv6sEU=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -1569,12 +1569,12 @@ final: prev: {
 
   b64-nvim = buildVimPlugin {
     pname = "b64.nvim";
-    version = "0-unstable-2025-07-07";
+    version = "0-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "taybart";
       repo = "b64.nvim";
-      rev = "a7570a62405296b693addc61e8f1485f717edbdf";
-      hash = "sha256-nu4nux21ghfcDfWtptsmaeUv4P6G+50TTDaH5wX0OXc=";
+      rev = "621b32e28680d051db9740eeb77c5003e3c529a4";
+      hash = "sha256-bpiHA5UnPYF6taZAD+JnS8WJcrt6G1sA7Cb6bEmZGLY=";
     };
     meta.homepage = "https://github.com/taybart/b64.nvim/";
     meta.license = unfree;
@@ -1639,12 +1639,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "0-unstable-2026-11-12";
+    version = "0-unstable-2026-11-17";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "c00467b7df50cc70004f6518c7da71032dc6e258";
-      hash = "sha256-yB79OANjv+tVGwfUW1AkwmOz+DmXlIyYksDouF1SReQ=";
+      rev = "889f8cd25152e4a1d5dba7b15815a592d145d601";
+      hash = "sha256-BWCWgqj9ZqBY4YLq2UnqRCuZJJLLPvB+t+Ix4USBO+c=";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -2744,12 +2744,12 @@ final: prev: {
 
   cmp-ai = buildVimPlugin {
     pname = "cmp-ai";
-    version = "0-unstable-2026-02-08";
+    version = "0-unstable-2026-11-17";
     src = fetchFromGitHub {
       owner = "tzachar";
       repo = "cmp-ai";
-      rev = "996c76519fa92abab8071e3a732f4c07265eb554";
-      hash = "sha256-XcXAtZYrWXoSp2wOPI3WJd2OqhoPpYT6CwrIEMYHGxU=";
+      rev = "2ca1411c11b27457af952e69534d10ae35d438ad";
+      hash = "sha256-ZwX5+zXBUTVbPjuRbeBWTCGO0UDFWD+crBC++lc2t0A=";
     };
     meta.homepage = "https://github.com/tzachar/cmp-ai/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-11-12";
+    version = "0.0.82-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "c275ff5b4b6a646a1109dfd19b80f3884d488999";
-      hash = "sha256-UC/ZsUQdteccoayv0IGyE7ti4w4LC2P8h8oV9d8AS/4=";
+      rev = "093ea39c3c7ca9c47ed9fac9144ccff0edde1d5d";
+      hash = "sha256-nWHHhzbBPIo7GYoNsCDWukveJjOQxf3kb6E8cFpvQCI=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4270,12 +4270,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-11-15";
+    version = "0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "c108feabbb78cb7b0323d5ba47f71580f36da6bc";
-      hash = "sha256-K4K7MLJFjAJADXZOmy7EoPo9lddg1lqvUc1ejHXCYQs=";
+      rev = "595543d937d9efdf3268884d5390726e9f17dd32";
+      hash = "sha256-tM6de8zvIQWlR/8fojcLNnqAxC1oL9UXeel+7A8rKdQ=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -5981,12 +5981,12 @@ final: prev: {
 
   fastfold = buildVimPlugin {
     pname = "fastfold";
-    version = "5.3-unstable-2025-06-04";
+    version = "5.3-unstable-2026-11-16";
     src = fetchFromGitHub {
       owner = "konfekt";
       repo = "fastfold";
-      rev = "c1ddfa1a0e00316d1161ce11438ec980348b8cb9";
-      hash = "sha256-9FgxQ2wtirjW9O+8I5JuBw7w+tToRdPnqT/kCdW8FtU=";
+      rev = "ea0c222d9b12b20a38f32dc033f92612c7521d33";
+      hash = "sha256-PTT8Pei3DcZF0qwRYeFY2ZJv9uEOEaU1SFgLxOQ0ois=";
     };
     meta.homepage = "https://github.com/konfekt/fastfold/";
     meta.license = unfree;
@@ -6879,11 +6879,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-11-04";
+    version = "1.1.0-unstable-2026-11-18";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "14aa6edec963fa0087c22db942593403ea98db5c";
-      hash = "sha256-uKmC8KI6HI//jOMJxomYW8gmHOIPDOJOdRp8tvxVD9k=";
+      rev = "da2296ef2cbeeb70294c6b4ac651eb5f6f061158";
+      hash = "sha256-2Tqf3K53l/RjtoQF50kdKgcndK9ZuXbPMuzWPjG/9sg=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -9749,12 +9749,12 @@ final: prev: {
 
   markdown-nvim = buildVimPlugin {
     pname = "markdown.nvim";
-    version = "0-unstable-2026-11-14";
+    version = "0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "tadmccorkle";
       repo = "markdown.nvim";
-      rev = "b65176ed072c725bc922d73d5239da52807c0cfa";
-      hash = "sha256-jKtrfei2TNoFRfhHWTCvdxVt5f90Mr7Ta1MKReqwNPA=";
+      rev = "b2fd7066a1be273ac98ec8cbeef2898912118d06";
+      hash = "sha256-CWz8cs08AMYpXXck9TGrJ7PWp5/R3fUPy6U/is3nBLw=";
     };
     meta.homepage = "https://github.com/tadmccorkle/markdown.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11318,12 +11318,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-11-13";
+    version = "1.4.0-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "c5d89d7e80913db4e33441184684d37e7327247d";
-      hash = "sha256-2S1XNP4YljBXZ9XGuLBjxGGSoiyDtYsq4K/DbkgHD48=";
+      rev = "f09a401eb60f91b146194079ece34bb4e3d23959";
+      hash = "sha256-2TQ3QYfXytERrt7jfblwfxq3YsIAchjDH3xQDPtrFxk=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11402,12 +11402,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-11-11";
+    version = "3.0.0-unstable-2026-11-17";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "aa99b440b266bcf7e03399f149ed46f981555fa3";
-      hash = "sha256-cTGyVY/2h44Yu2CwABtYY8BhEda/XwdsgYuAUidrIIs=";
+      rev = "17929b7b0b9c05fe3dfc788fbba9881eb9c1cbec";
+      hash = "sha256-VvV86T4iYaD9iQRfTrd9MWlwBSBDkj4I10ADcNyRoN8=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14085,12 +14085,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-11-14";
+    version = "0.10.0-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "04f17886f75416dfdc25374c950a52c63f0e98fe";
-      hash = "sha256-Io3LSH4vNqUk5N9+HBZzSpzxxUqT4TF/H5fxV2FS7m0=";
+      rev = "37e52c733ada9d8d544d53a763140ef1ba404353";
+      hash = "sha256-6ETageMMpoVYRc0ZKbVl4UAKH26ZyM0OUTkOOG6JyrE=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -17730,12 +17730,12 @@ final: prev: {
 
   telescope-frecency-nvim = buildVimPlugin {
     pname = "telescope-frecency.nvim";
-    version = "1.2.2-unstable-2026-05-21";
+    version = "1.2.2-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "nvim-telescope";
       repo = "telescope-frecency.nvim";
-      rev = "5479d8a269e30479280c59e44f805396127653e6";
-      hash = "sha256-gC3pmeBCUPDFvBSNNn6RXAbbeBRcIqiAyZVCO3TKJz4=";
+      rev = "2c145e1240fea3eed03a9d9ee99f1bbd9c52a3dd";
+      hash = "sha256-fvB9Oo/JjqZPCHNsUF5AJlfswkB32E4CL+EMd8eUCFg=";
     };
     meta.homepage = "https://github.com/nvim-telescope/telescope-frecency.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18320,12 +18320,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "1.0.0-unstable-2026-11-12";
+    version = "1.0.0-unstable-2026-11-17";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "81a7164d96fe65130118fa1c1b2ca31500364580";
-      hash = "sha256-g8TzvFr7xYL101vlDem+UUtS1xcxjvJ791Owp3c2KIM=";
+      rev = "17be7039d4668e288cf3707cbd3150758c4db344";
+      hash = "sha256-4B9jmSJ1m3A2332iOWUD+aJTgZEaE2eMEPo3BefvK98=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18334,12 +18334,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "01-unstable-2026-11-12";
+    version = "01-unstable-2026-11-17";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "21e92ddf942b95009da8087335b0586efeb27eb1";
-      hash = "sha256-5Um2F9PoLRjsIl60QOYbhTQwpqRGNBlLXDXBOnrveTM=";
+      rev = "444980354c7253bcbef3c3f458f5b027874f9194";
+      hash = "sha256-fnSn0DDryibSrM3R+9tDbQVVHrY1U/xPnVisJKL+DfM=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.license = unfree;
@@ -19164,12 +19164,12 @@ final: prev: {
 
   uv-nvim = buildVimPlugin {
     pname = "uv.nvim";
-    version = "0-unstable-2026-02-02";
+    version = "0-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "benomahony";
       repo = "uv.nvim";
-      rev = "b0bce1b61584fde99c316aa0587a4996c52df206";
-      hash = "sha256-RmvRKigES1/CHCtNTt/kRN46lOVp9PusVZuGh0Q0Ru0=";
+      rev = "62133bdaabba24e879a8b7fb8a75f24b54c2c9f6";
+      hash = "sha256-Ja+BwI7nWOXc9uoBvFMbWwfk7ROt0SBc1OQTbiukbcI=";
     };
     meta.homepage = "https://github.com/benomahony/uv.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19276,12 +19276,12 @@ final: prev: {
 
   vim-CtrlXA = buildVimPlugin {
     pname = "vim-CtrlXA";
-    version = "1.13-unstable-2025-10-11";
+    version = "1.13-unstable-2026-11-16";
     src = fetchFromGitHub {
       owner = "Konfekt";
       repo = "vim-CtrlXA";
-      rev = "7fd6163999a5ab1cc78852b82828218c59ae3cca";
-      hash = "sha256-WGSdiGoM7DEusdej7PdHRb7+1hzLuaWQgfYnXxyB3Vc=";
+      rev = "00b12ffacb196390709dd247074fc4e0cbb0ace3";
+      hash = "sha256-jRTvEOnayTUXPnirX1vhkPYRn++ZcY1Mv8Qx0MPPZZc=";
     };
     meta.homepage = "https://github.com/Konfekt/vim-CtrlXA/";
     meta.license = unfree;
@@ -19290,12 +19290,12 @@ final: prev: {
 
   vim-DetectSpellLang = buildVimPlugin {
     pname = "vim-DetectSpellLang";
-    version = "2.2-unstable-2026-10-05";
+    version = "2.2-unstable-2026-11-16";
     src = fetchFromGitHub {
       owner = "konfekt";
       repo = "vim-DetectSpellLang";
-      rev = "638a3d4e655e398cf9e28d6619ad81cbbd36448f";
-      hash = "sha256-IQLXvlzJUEBJdUB+rGHfEMhFIwQwv3nDuK//MjCipoo=";
+      rev = "da04e8ab4d275f5b7260423d1c1ec14cf1692370";
+      hash = "sha256-NVWYvToDLLA2gLSrQEIg1N91aazEBrY7bPJy+lof7yE=";
     };
     meta.homepage = "https://github.com/konfekt/vim-DetectSpellLang/";
     meta.license = unfree;
@@ -19738,12 +19738,12 @@ final: prev: {
 
   vim-alias = buildVimPlugin {
     pname = "vim-alias";
-    version = "1.7-unstable-2024-02-29";
+    version = "1.7-unstable-2026-11-16";
     src = fetchFromGitHub {
       owner = "Konfekt";
       repo = "vim-alias";
-      rev = "2acc37348d744fc600ba91cec6aa34a24ed77d42";
-      hash = "sha256-E+xLENJsOy//yKWWcVpRQEvbES9VnwaZ0E9/+U0dRJE=";
+      rev = "d8c0d78f88b9133afd85f4ec65efb6ef1bc65829";
+      hash = "sha256-lGusuCTfLUyxTRsy0LqsAOv04DNnpM5EZEknclfsH18=";
     };
     meta.homepage = "https://github.com/Konfekt/vim-alias/";
     meta.license = unfree;
@@ -22358,12 +22358,12 @@ final: prev: {
 
   vim-just = buildVimPlugin {
     pname = "vim-just";
-    version = "0-unstable-2026-09-07";
+    version = "0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "NoahTheDuke";
       repo = "vim-just";
-      rev = "81bf1e4d6b5286c3c7b640363b7053e15a62af5f";
-      hash = "sha256-oQj6myD/zGpbmLHlOWyXzOldde6tP6mh4Z+MOzAbOMU=";
+      rev = "af8ad7f5a3fe09a6550210adcbf555b6adaf3ead";
+      hash = "sha256-QNmUvQJWuGPMF+VQ3T4u6sgKLeiC2UlMISIlXQ+ZkDk=";
     };
     meta.homepage = "https://github.com/NoahTheDuke/vim-just/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24136,12 +24136,12 @@ final: prev: {
 
   vim-sentence-chopper = buildVimPlugin {
     pname = "vim-sentence-chopper";
-    version = "1.5-unstable-2026-10-22";
+    version = "1.5-unstable-2026-11-16";
     src = fetchFromGitHub {
       owner = "Konfekt";
       repo = "vim-sentence-chopper";
-      rev = "870f274c2cb502efa3d2633019c63f9c247cba61";
-      hash = "sha256-fq/fkKpSQV8D07ijjS0vTE3po6YGFmgWEAO33b+O/VY=";
+      rev = "cfdd49528d1f1057122bf935b1fec1446db30fbc";
+      hash = "sha256-ePENupEiEH5hBn6cYPVsaGqVU3wG2J/01XOnptgyoD0=";
     };
     meta.homepage = "https://github.com/Konfekt/vim-sentence-chopper/";
     meta.license = unfree;
@@ -24471,12 +24471,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2026-11-14";
+    version = "0.5.2-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "094d7711b0aae2ffd7c89bd3dac47d302fec6a0a";
-      hash = "sha256-1w4VRgrG7WP+8GbBAEyzfzefjjatmFyMGy+7YDVGBM4=";
+      rev = "094246c5659c42be92a4fd2da7987ac0c533e969";
+      hash = "sha256-5gJGSX/cIDA8X+TsVtMTPkHuQ2j2Zug8SXt5f/WUmSA=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -25002,12 +25002,12 @@ final: prev: {
 
   vim-tmux-navigator = buildVimPlugin {
     pname = "vim-tmux-navigator";
-    version = "1.0-unstable-2026-01-25";
+    version = "1.0-unstable-2026-11-18";
     src = fetchFromGitHub {
       owner = "christoomey";
       repo = "vim-tmux-navigator";
-      rev = "e41c431a0c7b7388ae7ba341f01a0d217eb3a432";
-      hash = "sha256-efqiRffnidYx+qjgsHyWshCFWgZp/ZrHl+Clt04pfpM=";
+      rev = "fb217852efb294a50a10507fc8d53709696b6e23";
+      hash = "sha256-b/nxmH/riqF4LBIFFF/kE89Gh6mrgztRJhfkAA5+ACw=";
     };
     meta.homepage = "https://github.com/christoomey/vim-tmux-navigator/";
     meta.license = getLicenseFromSpdxId "MIT";
