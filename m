From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] vimPlugins: update on 2026-11-16
Date: Mon, 16 Nov 2026 10:39:41 +0000
Message-ID: <588961.patch.4b6eb277d34d@nixpkgs.nixlore.dev>
In-Reply-To: <588961@nixpkgs.nixlore.dev>
References: <588961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588961/commits/4b6eb277d34d3e05348f60a287a60562b8fc1d58
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 136 +++++++++---------
 1 file changed, 68 insertions(+), 68 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c478d0e65c05..7b393898efaa 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-11-12";
+    version = "0-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "13a365fa7a893891fe8724390ad7e608d1c1c59b";
-      hash = "sha256-bMWWfbUtZxudy9R2Od/VnjNjBbQoCX0wNVp7UEM6pdU=";
+      rev = "e8c3d2225d6bf5e2cbe414952c247d7a3411849b";
+      hash = "sha256-nfOcCSP3TOwLJg1W+A1WD7z05DsDnNwPWEgYf7H/Hfg=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-11-10";
+    version = "0.0.82-unstable-2026-11-12";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "a5759a8307bdd0a9c2972239e38fbd2961dab3fa";
-      hash = "sha256-aFAsHZ4fJ+KGRRVDPhkgfsmAA+Ce2W2ekjgojRECm8M=";
+      rev = "c275ff5b4b6a646a1109dfd19b80f3884d488999";
+      hash = "sha256-UC/ZsUQdteccoayv0IGyE7ti4w4LC2P8h8oV9d8AS/4=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4270,12 +4270,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-10-30";
+    version = "0-unstable-2026-11-15";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "21df2fcdf4517a60343c42982171ca7400df1fad";
-      hash = "sha256-OPGYzmtr7ZxJJ0mcigplcvV2b+nV+xJ7eAzpMpgK+GM=";
+      rev = "c108feabbb78cb7b0323d5ba47f71580f36da6bc";
+      hash = "sha256-K4K7MLJFjAJADXZOmy7EoPo9lddg1lqvUc1ejHXCYQs=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -5112,12 +5112,12 @@ final: prev: {
 
   deoplete-nvim = buildVimPlugin {
     pname = "deoplete.nvim";
-    version = "6.1-unstable-2024-06-05";
+    version = "6.1-unstable-2026-11-12";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "deoplete.nvim";
-      rev = "e5a47d4a2f0b2b6f568e708163e2354097e611c6";
-      hash = "sha256-QgGMd+f3R89oCox7fcz0xDYhygTlrvMOC1TU+ZLwRbI=";
+      rev = "04a5a6e9c220892bf088d172030c40f970c52791";
+      hash = "sha256-tmls5qUC57TcFDyRWWviGGAePEmnqbjtjKLdfGgGHLk=";
     };
     meta.homepage = "https://github.com/Shougo/deoplete.nvim/";
     meta.license = unfree;
@@ -5518,12 +5518,12 @@ final: prev: {
 
   dropbar-nvim = buildVimPlugin {
     pname = "dropbar.nvim";
-    version = "14.2.1-unstable-2026-09-25";
+    version = "14.2.1-unstable-2026-11-15";
     src = fetchFromGitHub {
       owner = "Bekaboo";
       repo = "dropbar.nvim";
-      rev = "f7c6fa21e2a7c32576e7a1791774a3736987f467";
-      hash = "sha256-bxlbejtkSwKUQ0+H/+6k83hqUeBq29iHanpVxv7+cZk=";
+      rev = "75df03973f3a06a85300bc8ca1f9f68e935cb78e";
+      hash = "sha256-QGTSQnV1iVyuy6n1bRGO6HqE6ucEd8VD5SmLLBoHotI=";
     };
     meta.homepage = "https://github.com/Bekaboo/dropbar.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -6332,12 +6332,12 @@ final: prev: {
 
   focus-nvim = buildVimPlugin {
     pname = "focus.nvim";
-    version = "1.0.2-unstable-2026-02-08";
+    version = "1.0.2-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "nvim-focus";
       repo = "focus.nvim";
-      rev = "36ebedeebe82ebea250c9d671769194caa033902";
-      hash = "sha256-yKsfzEl2Dr53xPQ/5YSwCGAB610v2h5LpH0Lkmtf0GI=";
+      rev = "0f9047a403a4e6ed724c7870ea8ce0d59f1020a9";
+      hash = "sha256-4DSeFptX13YPZwMljeMAgtUnKDxPMMsT/Tn37v0oj+Y=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/nvim-focus/focus.nvim/";
@@ -6571,12 +6571,12 @@ final: prev: {
 
   fzf-vim = buildVimPlugin {
     pname = "fzf.vim";
-    version = "0-unstable-2026-09-30";
+    version = "0-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "fzf.vim";
-      rev = "023de3c0e158ff9c2b0992175af10be97c2f2158";
-      hash = "sha256-HP8uwFiAVvw0E+vIDnMdwZ+ovgRJPAnJarYqmDeYFS4=";
+      rev = "fe5f1fd45418c1a4d905f44a59357008058cc789";
+      hash = "sha256-2XHT/HmM+YhKsOkEa1jW00vdbiNCWrO1kWlMfm6Uv0k=";
     };
     meta.homepage = "https://github.com/junegunn/fzf.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8223,11 +8223,11 @@ final: prev: {
 
   iron-nvim = buildVimPlugin {
     pname = "iron.nvim";
-    version = "0-unstable-2026-10-09";
+    version = "0-unstable-2026-11-15";
     src = fetchFromGitHub {
       owner = "Vigemus";
       repo = "iron.nvim";
-      rev = "5e73b979e83b959b0965cf75ec8ee324afaf3d34";
+      rev = "412bda80063d88f92041322655c35e5c34f341a0";
       hash = "sha256-QLFQe/nU7E8A2O3K1iyS83+Ow8JLxud0sC/eOBx9iQ8=";
     };
     meta.homepage = "https://github.com/Vigemus/iron.nvim/";
@@ -8715,12 +8715,12 @@ final: prev: {
 
   langmapper-nvim = buildVimPlugin {
     pname = "langmapper.nvim";
-    version = "0-unstable-2026-03-24";
+    version = "0-unstable-2026-11-15";
     src = fetchFromGitHub {
       owner = "Wansmer";
       repo = "langmapper.nvim";
-      rev = "49462fd9f4f33cf8cfbaa779ba07d3c0b255cc06";
-      hash = "sha256-A3PMp8Wcg+I4qpKYB27HlQLYB60jKtfhs6+MqfPS3gs=";
+      rev = "a7b3e66d1ed624c7ebda6b652993a37797830298";
+      hash = "sha256-OuDw3RgLl7ZTVu1tEKI8jcjkmMXvlhLCBcMn4IKWMis=";
     };
     meta.homepage = "https://github.com/Wansmer/langmapper.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -9749,12 +9749,12 @@ final: prev: {
 
   markdown-nvim = buildVimPlugin {
     pname = "markdown.nvim";
-    version = "0-unstable-2026-11-11";
+    version = "0-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "tadmccorkle";
       repo = "markdown.nvim";
-      rev = "c2d9a9270825b92ad621a0f228e14077f6d9e248";
-      hash = "sha256-A8g6nV7f7Z2vw7+JF+ZkZraeuTJc3FHr885cEkZePrQ=";
+      rev = "b65176ed072c725bc922d73d5239da52807c0cfa";
+      hash = "sha256-jKtrfei2TNoFRfhHWTCvdxVt5f90Mr7Ta1MKReqwNPA=";
     };
     meta.homepage = "https://github.com/tadmccorkle/markdown.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11136,12 +11136,12 @@ final: prev: {
 
   ncm2-path = buildVimPlugin {
     pname = "ncm2-path";
-    version = "0-unstable-2019-02-20";
+    version = "0-unstable-2026-11-13";
     src = fetchFromGitHub {
       owner = "ncm2";
       repo = "ncm2-path";
-      rev = "84b1e6b5f28ced2245ff08e6694101f029fdfca8";
-      hash = "sha256-JI2WumolKC1SQqdrEqG+rUEdNA7dTzujkWIOQRpSD3s=";
+      rev = "5ecdf4a1c7d7a470cbbcb16dbfb0444c425fbed5";
+      hash = "sha256-dx8PY6qXmU8JLbtHVQ/PXORL6aBUcF/++b0kaLRyELQ=";
     };
     meta.homepage = "https://github.com/ncm2/ncm2-path/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11318,12 +11318,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-11-12";
+    version = "1.4.0-unstable-2026-11-13";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "5525b5fd18d81d1e4109e1f513c415b6023502c9";
-      hash = "sha256-o3Se02D7e3bQp8KPm2BAWoAEJbioOpUlFZ0vrL6Qn2o=";
+      rev = "c5d89d7e80913db4e33441184684d37e7327247d";
+      hash = "sha256-2S1XNP4YljBXZ9XGuLBjxGGSoiyDtYsq4K/DbkgHD48=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -12872,11 +12872,11 @@ final: prev: {
 
   nvim-dap-disasm = buildVimPlugin {
     pname = "nvim-dap-disasm";
-    version = "0-unstable-2026-11-10";
+    version = "0-unstable-2026-11-15";
     src = fetchgit {
       url = "https://codeberg.org/Jorenar/nvim-dap-disasm";
-      rev = "8aed212c9fbd5516048c90e1cedc163b27a507e8";
-      hash = "sha256-sdIe6EEV57elRxZVMLM7aTppI82bxwq3SizKCumqc/s=";
+      rev = "44c6eb0ec369962316b3d7c35d109be66666c6c1";
+      hash = "sha256-o/hL4uPhTCbo4x+SFdA+b7Frt+7mvdIPfiAkzL2ODDw=";
     };
     meta.homepage = "https://codeberg.org/Jorenar/nvim-dap-disasm";
     meta.license = unfree;
@@ -14085,12 +14085,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-11-07";
+    version = "0.10.0-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "19bdfc04f40ed2ccb3340591d125f759b0406875";
-      hash = "sha256-EuLuGBCFN7enVAP8PCSefWv6rYx3673hb59PIA9oAn8=";
+      rev = "04f17886f75416dfdc25374c950a52c63f0e98fe";
+      hash = "sha256-Io3LSH4vNqUk5N9+HBZzSpzxxUqT4TF/H5fxV2FS7m0=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14547,12 +14547,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "0-unstable-2026-11-06";
+    version = "0-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "419e67aee457406423e7cb4fc41d721ecda61bcd";
-      hash = "sha256-1JgzBSL5UdnE5fdMkMc0vGxi19q3Ogj9h/GjFyWQNYM=";
+      rev = "0ddca04c02aab8ba18d2072f9b855f3806adad54";
+      hash = "sha256-Wd0V9xHUuzF7vU9WPJH6zx5VWJRnfDOTtohICp7mlq0=";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14897,12 +14897,12 @@ final: prev: {
 
   outline-nvim = buildVimPlugin {
     pname = "outline.nvim";
-    version = "1.2.0-unstable-2026-10-26";
+    version = "1.2.0-unstable-2026-11-15";
     src = fetchFromGitHub {
       owner = "hedyhli";
       repo = "outline.nvim";
-      rev = "03ce1482222dc2bf1f781559508301f05382936d";
-      hash = "sha256-s17RigLhBQlg8Gk6DSxK/VUxo4Dvs1LIfnh4Q8DJmZc=";
+      rev = "d68517f2fb36f970506a06be823f87c019cec913";
+      hash = "sha256-Xzj4QN4n0ZK9lkuhtigexjiPJPxiz9+TtBYPEHoP18c=";
     };
     meta.homepage = "https://github.com/hedyhli/outline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -17028,12 +17028,12 @@ final: prev: {
 
   ssr-nvim = buildVimPlugin {
     pname = "ssr.nvim";
-    version = "0-unstable-2026-04-06";
+    version = "0-unstable-2026-11-13";
     src = fetchFromGitHub {
       owner = "cshuaimin";
       repo = "ssr.nvim";
-      rev = "7839acf6f940dc1c9210823a7c8b378df122765b";
-      hash = "sha256-nghSU9Lk5f6/yflhwudylgUSxjJnJNHmHxpPu8rZ1C8=";
+      rev = "6814a149a9b108220e1e3f5360566e3cc32a6a9f";
+      hash = "sha256-CmXMXwsuquYWwooiURCbWKweEnpxThV+QNpHQIYBMfQ=";
     };
     meta.homepage = "https://github.com/cshuaimin/ssr.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19542,12 +19542,12 @@ final: prev: {
 
   vim-addon-other = buildVimPlugin {
     pname = "vim-addon-other";
-    version = "0-unstable-2021-10-06";
+    version = "0-unstable-2026-01-04";
     src = fetchFromGitHub {
       owner = "MarcWeber";
       repo = "vim-addon-other";
-      rev = "450e22043f056b376f048d4689f4ad5e29fc91bc";
-      hash = "sha256-GOrCvVGEzMV1jccODq0rv5//hmC85mRo/SfbNlYlspE=";
+      rev = "506efbc9743ed040f074d34876ef0535c5edf069";
+      hash = "sha256-Bh2H/hfSSrp0uEXj+6BRrkMyg8v1e8BBu2ewG6XEH+Q=";
     };
     meta.homepage = "https://github.com/MarcWeber/vim-addon-other/";
     meta.license = unfree;
@@ -21278,12 +21278,12 @@ final: prev: {
 
   vim-floaterm = buildVimPlugin {
     pname = "vim-floaterm";
-    version = "0-unstable-2026-08-28";
+    version = "0-unstable-2026-11-13";
     src = fetchFromGitHub {
       owner = "voldikss";
       repo = "vim-floaterm";
-      rev = "7712701c5d20a0f9c935fbc2a6334083ce89b558";
-      hash = "sha256-t9XI0REUPz3P0b7L6BPWIliU23uoETxeUtELCZiNIuE=";
+      rev = "c74c5cd791befcd1000cbee35f07d45b912908e3";
+      hash = "sha256-0xPgEKT5i9ZmV4+Qa8crxPoS+egW5rNgF3iIae9xwcY=";
     };
     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -22722,12 +22722,12 @@ final: prev: {
 
   vim-maktaba = buildVimPlugin {
     pname = "vim-maktaba";
-    version = "0.15.0-unstable-2023-03-21";
+    version = "0.15.0-unstable-2026-11-13";
     src = fetchFromGitHub {
       owner = "google";
       repo = "vim-maktaba";
-      rev = "fe95bb10f6bb250943a44632107f6a3d76ce5f28";
-      hash = "sha256-lCtftTLhZGoe4kfV43xwEvN5Xq/LVzzmENQHHCshS+M=";
+      rev = "c9fd222c7ea3bde0952d2b879085e368ea75837b";
+      hash = "sha256-n1vu2Rx6EAWKjLsUbRQjXcsm3YrWGjmcKcRAbi3kxRg=";
     };
     meta.homepage = "https://github.com/google/vim-maktaba/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -23520,12 +23520,12 @@ final: prev: {
 
   vim-pets = buildVimPlugin {
     pname = "vim-pets";
-    version = "0-unstable-2026-11-05";
+    version = "0-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "MeF0504";
       repo = "vim-pets";
-      rev = "a7873595d9b509c243f67a527b188b7f7d84f989";
-      hash = "sha256-LyLCD5wqi8amSi/BJ6SGctYMwjR23Qqu1zZUOrx4po4=";
+      rev = "af1775246e447da5f28645812c79b6ded3b0c45e";
+      hash = "sha256-KGPSWtZjIzk/bbIwihQCGeaaxoKhoGExdSEpLcnejcw=";
     };
     meta.homepage = "https://github.com/MeF0504/vim-pets/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24471,12 +24471,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2026-10-29";
+    version = "0.5.2-unstable-2026-11-14";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "42f88e79a465e9682783a09b816641c944775424";
-      hash = "sha256-JhsUn9uGYljbDUIqLCOKvcHgkZLqmBIHa7tLw+Wm54Y=";
+      rev = "094d7711b0aae2ffd7c89bd3dac47d302fec6a0a";
+      hash = "sha256-1w4VRgrG7WP+8GbBAEyzfzefjjatmFyMGy+7YDVGBM4=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26503,12 +26503,12 @@ final: prev: {
 
   zen-nvim = buildVimPlugin {
     pname = "zen.nvim";
-    version = "0-unstable-2026-11-01";
+    version = "0-unstable-2026-11-15";
     src = fetchFromGitHub {
       owner = "sand4rt";
       repo = "zen.nvim";
-      rev = "79580b921883867481fe35a77c56eb306e796aa2";
-      hash = "sha256-YU4D5Y098twfyC2dKrO3Zj70B4ZRriiGkCh9qaBOWlM=";
+      rev = "39c4ce6f8317beae6ef8aa0be5ae9a833131b95f";
+      hash = "sha256-ReP4OJrmTDEeG5ZtpzBFsELiPmI3fq98OEavkfNLXp4=";
     };
     meta.homepage = "https://github.com/sand4rt/zen.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
