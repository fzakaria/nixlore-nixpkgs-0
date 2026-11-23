From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] vimPlugins: update on 2026-11-23
Date: Mon, 23 Nov 2026 10:46:32 +0000
Message-ID: <592074.patch.0ca1047047a3@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/0ca1047047a389bbb5f7be842682bcd25ef6b46a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 136 +++++++++---------
 1 file changed, 68 insertions(+), 68 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 3b2e0cf7f5f2..f08971b4bfee 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-11-19";
+    version = "0-unstable-2026-11-22";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "a0479e8a6d5d3471899d2be630fd207f4804dc7d";
-      hash = "sha256-6MlDrQb3PPWpNcJiTlL8Z1PSdD6Y+BBg6qdJ2wv6sEU=";
+      rev = "ffbe34a31de0cf696f688e7d9e226dc5b86b4323";
+      hash = "sha256-X/tefvPG9g+kcTeHsbURVdtBJImJb64P4wNVRQtOVss=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -1639,12 +1639,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "0-unstable-2026-11-17";
+    version = "0-unstable-2026-11-22";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "889f8cd25152e4a1d5dba7b15815a592d145d601";
-      hash = "sha256-BWCWgqj9ZqBY4YLq2UnqRCuZJJLLPvB+t+Ix4USBO+c=";
+      rev = "4b09047007a23f77db1de9818c693556445bbaab";
+      hash = "sha256-0/Ki2obAK0jO0R54KVn/+K5dLfUqvyniPm2rpUlB59E=";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -1905,12 +1905,12 @@ final: prev: {
 
   blink-cmp-git = buildVimPlugin {
     pname = "blink-cmp-git";
-    version = "3.0.0-unstable-2026-10-09";
+    version = "3.0.0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "Kaiser-Yang";
       repo = "blink-cmp-git";
-      rev = "52fae6028287b5c2663f26e60a9db00ff647c4d3";
-      hash = "sha256-ieP00W8jLB7qgV1DiU2+zyr8IiEttMCVgh8EY9zPQIw=";
+      rev = "4f1f129262d6e54f1ededce056b59b54c096f81c";
+      hash = "sha256-0JbyLkVkwyCZ7ZjsSDT9oigOLBwItbqd+8qaImNL9zY=";
     };
     meta.homepage = "https://github.com/Kaiser-Yang/blink-cmp-git/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -2437,12 +2437,12 @@ final: prev: {
 
   chadtree = buildVimPlugin {
     pname = "chadtree";
-    version = "0-unstable-2026-01-18";
+    version = "0-unstable-2026-11-22";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "chadtree";
-      rev = "6c37557462f9a8b51d0fc873c63863672a45cf5a";
-      hash = "sha256-sHBPnylcJIO4dOrfZiYLPQLzCnTdwBkjXcJl1VZ8k0I=";
+      rev = "0a2e1a21c95cd4512190a2cb7d692749e8e115a8";
+      hash = "sha256-manqgDSyTDiQcjzsVZTCphI10aB6Z7yDyzCrzq+mnhI=";
     };
     meta.homepage = "https://github.com/ms-jpq/chadtree/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-11-18";
+    version = "0.0.82-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "093ea39c3c7ca9c47ed9fac9144ccff0edde1d5d";
-      hash = "sha256-nWHHhzbBPIo7GYoNsCDWukveJjOQxf3kb6E8cFpvQCI=";
+      rev = "799b7f49f0b49875c96ad97a38a4c7118c5355f5";
+      hash = "sha256-MlQMpYoIzDFLZ0Uu7/pUp2XjmQdjXrrlCTnW69evzp8=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6975,12 +6975,12 @@ final: prev: {
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "0.11-unstable-2026-10-18";
+    version = "0.11-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "5622d97078b30d853a0dfaf8cba204263a60c99a";
-      hash = "sha256-HX+jtsTtz1QgYtrgfW7wNZ2X4HwCjOmEA8hz12uwdFA=";
+      rev = "7be72a67e3850d9dae7fd46681c7c8d521e1d98c";
+      hash = "sha256-wJczCxJ8X/JVxw+IyBx8JF5fOZgZYoOMC4gm0mP1izc=";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8799,12 +8799,12 @@ final: prev: {
 
   lazygit-nvim = buildVimPlugin {
     pname = "lazygit.nvim";
-    version = "0-unstable-2026-09-20";
+    version = "0-unstable-2026-11-20";
     src = fetchFromGitHub {
       owner = "kdheepak";
       repo = "lazygit.nvim";
-      rev = "9ffc6103926718f7070fb4017694543cd7dc9718";
-      hash = "sha256-wbNjuB1SZIcLlOBaOijKQVaet2XiAIpLOvvkLsCAaM0=";
+      rev = "8557434b285217fd0e284da252638567cebb3240";
+      hash = "sha256-AvaPgljTOqAlPhHxjRNg4wURL+s2w0FGEYdUiguzS8A=";
     };
     meta.homepage = "https://github.com/kdheepak/lazygit.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8869,11 +8869,11 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "0-unstable-2026-09-27";
+    version = "0-unstable-2026-11-19";
     src = fetchgit {
       url = "https://codeberg.org/andyg/leap.nvim/";
-      rev = "277e04fad21e3af05a55cc414757b09a704f2a92";
-      hash = "sha256-Yd64QLzeKWcfJEWkvr9944aKPkgNmlsN/OpARVFRBes=";
+      rev = "5af48b78f6c1310ab1f61131d785387faae4cdd4";
+      hash = "sha256-nSoPykl8fgWn5XeZh4QlHo1dSHX3xkwSlqSYYwvDy24=";
     };
     meta.homepage = "https://codeberg.org/andyg/leap.nvim/";
     meta.license = unfree;
@@ -11304,12 +11304,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-11-18";
+    version = "1.4.0-unstable-2026-11-21";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "f09a401eb60f91b146194079ece34bb4e3d23959";
-      hash = "sha256-2TQ3QYfXytERrt7jfblwfxq3YsIAchjDH3xQDPtrFxk=";
+      rev = "ed2b0b38a2e1bc00f8140190793b68a6d5ec1817";
+      hash = "sha256-Zulbb8/3kjNLjOT1wED/eJyomo1lbrfSSwb8+PlUU4A=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -12174,12 +12174,12 @@ final: prev: {
 
   netrw-nvim = buildVimPlugin {
     pname = "netrw.nvim";
-    version = "0-unstable-2026-05-05";
+    version = "0-unstable-2026-11-22";
     src = fetchFromGitHub {
       owner = "prichrd";
       repo = "netrw.nvim";
-      rev = "3f643df59951d9adc4cf348cefe435fcdb5a3671";
-      hash = "sha256-Sc02VHx9U8lW5YWG7GkvmYwvZL9WBlsnYdmSPZnulVk=";
+      rev = "3daee12345d45cd2804a3ae3a31c1f747fdeb54a";
+      hash = "sha256-PET5uwLfJ/tmpfXwGMICjcx99wPTfueWUOIUapEKfeg=";
     };
     meta.homepage = "https://github.com/prichrd/netrw.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12439,12 +12439,12 @@ final: prev: {
 
   none-ls-nvim = buildVimPlugin {
     pname = "none-ls.nvim";
-    version = "0-unstable-2026-11-06";
+    version = "0-unstable-2026-11-23";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "none-ls.nvim";
-      rev = "0b281893e36fe147077b49f022bf9cd78af3ad12";
-      hash = "sha256-5K72YseU+NWb2hzK7JZVrkRuZn9pmGKUJKGP+yWtrgE=";
+      rev = "df7be04d6de5781cc5546168aedbae854987f495";
+      hash = "sha256-TXbG7lLIuDVmQPoZX4C6qArTv+2hFfX17fSL9zWMhuU=";
     };
     meta.homepage = "https://github.com/nvimtools/none-ls.nvim/";
     meta.license = getLicenseFromSpdxId "Unlicense";
@@ -13414,11 +13414,11 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "05-unstable-2026-10-29";
+    version = "05-unstable-2026-11-19";
     src = fetchgit {
       url = "https://codeberg.org/mfussenegger/nvim-lint/";
-      rev = "52107ce2076a27a285af781248e2c59bad817cd0";
-      hash = "sha256-Q/UqA4DQ242FXcUYYAB7RWQ6RdUkDC57M97k3SWx2Gw=";
+      rev = "6bf29b9dbdad60b38b489b23309c22ba6d4c915a";
+      hash = "sha256-N8Db2DU0swrBdULCqTSrWX2mtiX8QFpzNwA5y28uh8Q=";
     };
     meta.homepage = "https://codeberg.org/mfussenegger/nvim-lint/";
     meta.license = unfree;
@@ -13595,12 +13595,12 @@ final: prev: {
 
   nvim-next = buildVimPlugin {
     pname = "nvim-next";
-    version = "0-unstable-2024-10-09";
+    version = "0-unstable-2026-11-22";
     src = fetchFromGitHub {
       owner = "ghostbuster91";
       repo = "nvim-next";
-      rev = "9c71ab7dd934ed82376cb4a26d3a8baa0048f0e1";
-      hash = "sha256-ACDsnUqTYok+uea9O/vW4qu/GJgV9d6WTdUCRjSALvo=";
+      rev = "b7ee6b383cf2d8cbe316d907a374f1aabe9142ba";
+      hash = "sha256-0UFtC4CMMb7mLfaN1QxcOnk3tqYdgIGIS1nNac20Oig=";
     };
     meta.homepage = "https://github.com/ghostbuster91/nvim-next/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14071,12 +14071,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-11-18";
+    version = "0.10.0-unstable-2026-11-21";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "37e52c733ada9d8d544d53a763140ef1ba404353";
-      hash = "sha256-6ETageMMpoVYRc0ZKbVl4UAKH26ZyM0OUTkOOG6JyrE=";
+      rev = "52773f0d13a0c11d0c3ef33c14ab6ecc1c17148b";
+      hash = "sha256-30qOzooNxnslxwWZ1nNo59beAn5FVOCutBNLkvd1uzI=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14883,12 +14883,12 @@ final: prev: {
 
   outline-nvim = buildVimPlugin {
     pname = "outline.nvim";
-    version = "1.2.0-unstable-2026-11-15";
+    version = "1.2.0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "hedyhli";
       repo = "outline.nvim";
-      rev = "d68517f2fb36f970506a06be823f87c019cec913";
-      hash = "sha256-Xzj4QN4n0ZK9lkuhtigexjiPJPxiz9+TtBYPEHoP18c=";
+      rev = "6f95d46ff1d128fd4e6ec77f660caec6ad40a122";
+      hash = "sha256-o4dMbOiqdfcFcNdsWkAkHJTj5/dHh4wRX7FKALmJvQE=";
     };
     meta.homepage = "https://github.com/hedyhli/outline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15893,12 +15893,12 @@ final: prev: {
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "0-unstable-2026-10-29";
+    version = "0-unstable-2026-11-21";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "ea18f97c58276e213736c9f0193f7aa4c690693e";
-      hash = "sha256-+9ipMoZ34l8Zdk8NDteeNVuD610pfcKvZYZpO5egnV8=";
+      rev = "4d70acfa9202a955a0e6210ffcdff501af08ff17";
+      hash = "sha256-dqkHb3fnuTBTw7owKSj33okjeqjslSJLHkeZyQYtVJE=";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -17773,12 +17773,12 @@ final: prev: {
 
   telescope-git-conflicts-nvim = buildVimPlugin {
     pname = "telescope-git-conflicts.nvim";
-    version = "0-unstable-2024-01-14";
+    version = "0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "Snikimonkd";
       repo = "telescope-git-conflicts.nvim";
-      rev = "1ac7040f601d16ab3800bdda6f5912a0e385cb29";
-      hash = "sha256-W4rQdKEv4ydhVE1PK/R26eKQTKlqO7zVjY6EfQ/jslg=";
+      rev = "a3301df698bc4f5b1b5d719f6320e5fc417bc24e";
+      hash = "sha256-3iqjK3VJ6uH/VIwfzYNmwYboQ9UchKN4vQZunYwIAMA=";
     };
     meta.homepage = "https://github.com/Snikimonkd/telescope-git-conflicts.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18306,12 +18306,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "1.0.0-unstable-2026-11-17";
+    version = "1.0.0-unstable-2026-11-22";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "17be7039d4668e288cf3707cbd3150758c4db344";
-      hash = "sha256-4B9jmSJ1m3A2332iOWUD+aJTgZEaE2eMEPo3BefvK98=";
+      rev = "42ccfb9b1a88a5c0419231f0c9e0067379f28f34";
+      hash = "sha256-fvz/ldP5PDhT077EEttinDIo6CsD8hEx7l1WQy9AT7c=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18320,12 +18320,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "01-unstable-2026-11-17";
+    version = "01-unstable-2026-11-22";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "444980354c7253bcbef3c3f458f5b027874f9194";
-      hash = "sha256-fnSn0DDryibSrM3R+9tDbQVVHrY1U/xPnVisJKL+DfM=";
+      rev = "8f639a1cede386e061ec1488f538d46b8895f7e2";
+      hash = "sha256-mHN1cvbbTzVd/Bf0cJjmZeWkIbs0r5zlx2GakmOSxp0=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.license = unfree;
@@ -22348,8 +22348,8 @@ final: prev: {
     src = fetchFromGitHub {
       owner = "NoahTheDuke";
       repo = "vim-just";
-      rev = "af8ad7f5a3fe09a6550210adcbf555b6adaf3ead";
-      hash = "sha256-QNmUvQJWuGPMF+VQ3T4u6sgKLeiC2UlMISIlXQ+ZkDk=";
+      rev = "962c13b3a1ce19fb03054a8196653c4b5ba380db";
+      hash = "sha256-xGDRDBAdiKQnAguDUjUx10sSvSPNULZYPGtgwFPBjR0=";
     };
     meta.homepage = "https://github.com/NoahTheDuke/vim-just/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24457,12 +24457,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2026-11-19";
+    version = "0.5.2-unstable-2026-11-21";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "094246c5659c42be92a4fd2da7987ac0c533e969";
-      hash = "sha256-5gJGSX/cIDA8X+TsVtMTPkHuQ2j2Zug8SXt5f/WUmSA=";
+      rev = "adf1a4c84257ec9d13ba15d28aa8df7fd63bd0dc";
+      hash = "sha256-mkvcQ3sCoQPhnFJGTN1aVSfzkfVP3vw/w/OcKkvtWZI=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -25296,12 +25296,12 @@ final: prev: {
 
   vim-vue-plugin = buildVimPlugin {
     pname = "vim-vue-plugin";
-    version = "2021_03_29-unstable-2026-10-21";
+    version = "2021_03_29-unstable-2026-11-20";
     src = fetchFromGitHub {
       owner = "leafOfTree";
       repo = "vim-vue-plugin";
-      rev = "18c1d17f599ccd32d571e345e0cd1bbcc17dcaa3";
-      hash = "sha256-LrIUY/LyR2Xdcvea6OHtD4Oq4gcZebLpK2b6tJTRDA0=";
+      rev = "19dc2817e9fc81f6c3c3d942ded57b94d26b4ed0";
+      hash = "sha256-oVI6Ih0kOsIl+pL/NP09Ic004Nx6N+TM6cCAi7T9dlw=";
     };
     meta.homepage = "https://github.com/leafOfTree/vim-vue-plugin/";
     meta.license = getLicenseFromSpdxId "Unlicense";
@@ -26361,12 +26361,12 @@ final: prev: {
 
   yats-vim = buildVimPlugin {
     pname = "yats.vim";
-    version = "0-unstable-2026-10-06";
+    version = "0-unstable-2026-11-19";
     src = fetchFromGitHub {
       owner = "HerringtonDarkholme";
       repo = "yats.vim";
-      rev = "b8cbca1e5e7bda07c849c193ebd10a68bf0c4396";
-      hash = "sha256-hLul7Aabunp6sQ/VD0hn8k+PjCo/Ty/F2VeHwUV8+JE=";
+      rev = "42798584885e5d1a02bf58b75c4bbdefd23be9e4";
+      hash = "sha256-JjdDVOSYURXJcKfbb3r//08tyN+1Iqe2bu3eT9eGNbM=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
