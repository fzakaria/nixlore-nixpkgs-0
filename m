From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] vimPlugins: update on 2026-10-22
Date: Sat, 24 Oct 2026 04:16:58 +0000
Message-ID: <578161.patch.7c2451b45b82@nixpkgs.nixlore.dev>
In-Reply-To: <578161@nixpkgs.nixlore.dev>
References: <578161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578161/commits/7c2451b45b82d58e71bc6094c43bbc2c5469b778
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 193 +++++++++---------
 1 file changed, 97 insertions(+), 96 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0a65ad4b328a..889ad7e67db5 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-10-15";
+    version = "0-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "7fca30f2890a6acf9d21d194876c6ac960d92070";
-      hash = "sha256-MAm4hVrZRYXNSBeUKlVr3GuDOkSXrvxYzGzJ0dQ9Vrs=";
+      rev = "98c0d97389a1d46d7ee442161e05e4175d3763ec";
+      hash = "sha256-KXMpFhJMp2Lsew5S2tQSBXJ3mKLbQXgaufdh4CZJv6w=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -883,12 +883,12 @@ final: prev: {
 
   ale = buildVimPlugin {
     pname = "ale";
-    version = "4.0.0-unstable-2026-08-21";
+    version = "4.0.0-unstable-2026-10-20";
     src = fetchFromGitHub {
       owner = "dense-analysis";
       repo = "ale";
-      rev = "e1789bc54483d76ac9ddb40b633d1645c8281914";
-      hash = "sha256-aW0Gs10xe0sKptS7tPee/n9RoZRfrnZQKYd5X+MfEEk=";
+      rev = "422c0e8ef42e2315a5b58dc281fccc59b816c37a";
+      hash = "sha256-dRH3QsEY73D5A8Q6ua7T1WBnRUkeKoWvx87gaR43ajM=";
     };
     meta.homepage = "https://github.com/dense-analysis/ale/";
     meta.license = getLicenseFromSpdxId "BSD-2-Clause";
@@ -1583,12 +1583,12 @@ final: prev: {
 
   baleia-nvim = buildVimPlugin {
     pname = "baleia.nvim";
-    version = "1.4.0-unstable-2026-06-01";
+    version = "1.4.0-unstable-2026-10-20";
     src = fetchFromGitHub {
       owner = "m00qek";
       repo = "baleia.nvim";
-      rev = "710537ff5cd669c5a76c5f5b6a9169fd9b913d18";
-      hash = "sha256-oaNJjsC67wqvAtRMXtMOtHBFZCuqXpM5zBELzphcBC0=";
+      rev = "14c279cc7241d97585f8000dfd7dcdbca9fb4458";
+      hash = "sha256-6N+Nuute1cWwBxYekxEgMMVqUwCfs7fH6eq6WQlcfd4=";
     };
     meta.homepage = "https://github.com/m00qek/baleia.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -1667,12 +1667,12 @@ final: prev: {
 
   base46 = buildVimPlugin {
     pname = "base46";
-    version = "0-unstable-2026-09-25";
+    version = "0-unstable-2026-10-18";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "base46";
-      rev = "7df2bd89295db00b649cbc49bdf6fe5a1cc5df3b";
-      hash = "sha256-LIYAurLRSHnGtDUvxUvIE0PJ1cZ6L0M4nQ+a1H2SgJg=";
+      rev = "19023074b28ef5554909d27d934353603df256f0";
+      hash = "sha256-1hWdr4UNnRo4Jfi5tPjJEQE8Ft6WFOxMeoHTHhTnvac=";
     };
     meta.homepage = "https://github.com/nvchad/base46/";
     meta.license = unfree;
@@ -2688,12 +2688,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-08-31";
+    version = "0-unstable-2026-10-19";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "ee807ac4e62591720de2f6ad0abbfb966c4c7b97";
-      hash = "sha256-6YL/Dxay4d59jaeGJO7G9G4/hp8OGyBtYDZTXycsGMc=";
+      rev = "83c098a015f9db5e83c8ef3dba1c2a5d43238695";
+      hash = "sha256-Hq3ceQBEKHveNrSlkuYHDPzBPHfRZcaIXvhQPxk4N3g=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -3009,12 +3009,12 @@ final: prev: {
 
   cmp-git = buildVimPlugin {
     pname = "cmp-git";
-    version = "0-unstable-2026-05-17";
+    version = "0-unstable-2026-10-22";
     src = fetchFromGitHub {
       owner = "petertriho";
       repo = "cmp-git";
-      rev = "e645f69b93eede43fb644bb1a0b1db3eef1108a3";
-      hash = "sha256-6gxJkiJqUMB2xKx3z7v4OVUCFHDml8F7Ffs2JwiXo00=";
+      rev = "23852d0540276b92efb19db8d0116f3a2de391e6";
+      hash = "sha256-r0b2Ve1uIcz1mgt3E4VDtrpx8XtWoGtAQgtHz6Xy1wA=";
     };
     meta.homepage = "https://github.com/petertriho/cmp-git/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3527,12 +3527,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-10-07";
+    version = "0.0.82-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "9b05543cf78fc6aa45c26a4eeac86600615aacc4";
-      hash = "sha256-pQalC1x0QjO/Dcw9fKe+NFDMA7D4+oTVxc5dbPM6L1A=";
+      rev = "389b2c85584679bb46fe73f7ad7798c8eb6aabf3";
+      hash = "sha256-cHm4mjMxmw+IbnhlwQZrXEItgQfXlqylTy5lAAwk+tY=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4214,12 +4214,12 @@ final: prev: {
 
   coq-thirdparty = buildVimPlugin {
     pname = "coq.thirdparty";
-    version = "0-unstable-2026-06-21";
+    version = "0-unstable-2026-10-19";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq.thirdparty";
-      rev = "a021e24f1ff538d339aece0de80d621b68862701";
-      hash = "sha256-x08Ggz/maGv1tUY0P0ITFym+4W8vg6sXPLgGo6kXFNQ=";
+      rev = "6664bb1b063e6682317ce739077e7f18f6fcb23b";
+      hash = "sha256-wi+eBG1H7BP85E9PEb430NPkphFQmZ3lCAFEJT1uz58=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq.thirdparty/";
     meta.license = unfree;
@@ -4242,12 +4242,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-09-22";
+    version = "0-unstable-2026-10-19";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "0cdbf99893729c5ffa74064382efc53364d7045d";
-      hash = "sha256-cAIZQcBVqTyaPW2+hH8kZRyTu8M1RQzLjLnHI4moICg=";
+      rev = "765da9f5faa5202956c6330d278d9101c58d87f3";
+      hash = "sha256-meDuImXeEcPOoC/X+5tesJ46N/hoK/3nL3IdrsZq0b4=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -6192,12 +6192,12 @@ final: prev: {
 
   floaterm = buildVimPlugin {
     pname = "floaterm";
-    version = "0-unstable-2025-11-24";
+    version = "0-unstable-2026-10-19";
     src = fetchFromGitHub {
       owner = "nvzone";
       repo = "floaterm";
-      rev = "fc2efaf25eeefcb33177d5807c0c745e125cf293";
-      hash = "sha256-kTjE44pp02ZEJUp42p459l4WQA8oQ9SU8AuCxXFYm/k=";
+      rev = "4f24e90f1281d6a848c96adb6501573c8e0e406b";
+      hash = "sha256-diY6BJeJ4bSuM9hA6xGZrSuSCLb2jET1Q/BDg5We8tA=";
     };
     meta.homepage = "https://github.com/nvzone/floaterm/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -6933,12 +6933,12 @@ final: prev: {
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "0.11-unstable-2026-10-11";
+    version = "0.11-unstable-2026-10-18";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "eb08c23f0bb291905cac63d81cd68f6a994c81e6";
-      hash = "sha256-f6ukfkZu75BoJ125XaCfbkyFlIYBMQeX57lfl7LJTbA=";
+      rev = "5622d97078b30d853a0dfaf8cba204263a60c99a";
+      hash = "sha256-HX+jtsTtz1QgYtrgfW7wNZ2X4HwCjOmEA8hz12uwdFA=";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -7326,11 +7326,11 @@ final: prev: {
 
   hare-vim = buildVimPlugin {
     pname = "hare.vim";
-    version = "0-unstable-2026-08-31";
+    version = "0-unstable-2026-10-18";
     src = fetchgit {
       url = "https://git.sr.ht/~sircmpwn/hare.vim";
-      rev = "f2227b2cb5388ae723a37f984184746c9c4a65f3";
-      hash = "sha256-+7K2UkyYxJkd5CPG8bJE2vAFqzUq05xQt8uZlwvG1qQ=";
+      rev = "c9b6beb14b14d8a7cb06c8e3d2e28fd3ebc516a3";
+      hash = "sha256-YlVQd7J04wCR1t0ToLCGqNmwBcT5dDrX1nQpzMKLv8o=";
     };
     meta.homepage = "https://git.sr.ht/~sircmpwn/hare.vim";
     meta.license = unfree;
@@ -7395,12 +7395,12 @@ final: prev: {
 
   haskell-snippets-nvim = buildVimPlugin {
     pname = "haskell-snippets.nvim";
-    version = "1.5.0-unstable-2026-06-22";
+    version = "1.5.0-unstable-2026-10-19";
     src = fetchFromGitHub {
       owner = "mrcjkb";
       repo = "haskell-snippets.nvim";
-      rev = "5be33b79f0320ad9ef7f558507f2e365deebef4f";
-      hash = "sha256-/xJ1Wx6Y24NvrbX4+v2lF+anEhP14p+N9jc2/p859LU=";
+      rev = "c85f8e3b788b1cafcdad758c38afecf73d5cd242";
+      hash = "sha256-fkOlNqrlF4FFBi7RJTQta6mEB7k5oQY3h7tuzIHa/AA=";
     };
     meta.homepage = "https://github.com/mrcjkb/haskell-snippets.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-2.0-only";
@@ -8013,12 +8013,12 @@ final: prev: {
 
   indent-o-matic = buildVimPlugin {
     pname = "indent-o-matic";
-    version = "0-unstable-2026-07-24";
+    version = "0-unstable-2026-10-16";
     src = fetchFromGitHub {
       owner = "Darazaki";
       repo = "indent-o-matic";
-      rev = "81fa0e03bd2615a23b23312512371a2fc47fc0a4";
-      hash = "sha256-cfHfASlsw1zw82IntAX/0aEQ3fGqdWIkdpX+gdTh/X4=";
+      rev = "0fadef43f311f673b6de0e39ceed3cc69fd49062";
+      hash = "sha256-0BZYGy/eW5g6Nn4d/rASuAK4MDbGGYWn9ftqY+mTC+E=";
     };
     meta.homepage = "https://github.com/Darazaki/indent-o-matic/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8322,12 +8322,13 @@ final: prev: {
 
   jinja-vim = buildVimPlugin {
     pname = "jinja.vim";
-    version = "0-unstable-2026-09-20";
+    version = "0-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "HiPhish";
       repo = "jinja.vim";
-      rev = "236ac330ef26bd4bc20121f3a8cb90376c5a7631";
-      hash = "sha256-2ycCurboiCgN54TExh91kBEZtcMpSGwKY5QMslaByKs=";
+      rev = "d3ab7a8f9d084aa30e93e8d891c872ab32cdbb34";
+      hash = "sha256-JpZSe6Z4SbxRhxqTktZjwN2V43UX31kuUzrTIxr3DYA=";
+      fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/HiPhish/jinja.vim/";
     meta.license = unfree;
@@ -11275,12 +11276,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-10-15";
+    version = "1.4.0-unstable-2026-10-22";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "7bef87a16e161b3311b76ec5aa4ad8581935788e";
-      hash = "sha256-AyD3bmf+3qlwC77ViC5+KUn4DI/dmQnAzkgLwUS0J3Q=";
+      rev = "c332db46ff4d44e0389aaaf857d20d98c3286373";
+      hash = "sha256-VnPdWGpfcteFFIIC5PY5NRB7HCSzll1N1xBhxaHt0/0=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11359,12 +11360,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-10-14";
+    version = "3.0.0-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "a6549816e62cec7037f1549d8f1659d45635370c";
-      hash = "sha256-B2phtEz/UfqooGgIy2RGmKgTiYOOwMP1nIr1qKp9Uy0=";
+      rev = "832a2db084ac25c2801fd73a3fab58f3c82ed2ec";
+      hash = "sha256-k3m7YISTuXPkO1USGb7RBbExBuRmcyx7d01QgToGOCU=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12522,12 +12523,12 @@ final: prev: {
 
   nvchad = buildVimPlugin {
     pname = "nvchad";
-    version = "2.5-unstable-2026-07-03";
+    version = "2.5-unstable-2026-10-19";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "nvchad";
-      rev = "add44b952d631981614bbb8cfc6f7002f296dfe6";
-      hash = "sha256-EuP+/HWJgqwG5LR2rNvtq7mhFkUDs0oyeG6xbbPogC4=";
+      rev = "262f103d3cbe22da7f352c9e01306cf5a34fd8a1";
+      hash = "sha256-HVnS+W4laBFrQV8w99FQx50V1l6NwE9XXuggq6JPo6U=";
     };
     meta.homepage = "https://github.com/nvchad/nvchad/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -12536,12 +12537,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "0-unstable-2026-08-31";
+    version = "0-unstable-2026-10-18";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "6ced1135d2d1f87ae01fe0995977372eef42cd03";
-      hash = "sha256-9i4j/4M+B2foHpoVICjaSIh4mg4nzsfGJO4mOHi5e6g=";
+      rev = "78c96eee08ad8eb73e39f7aeff8d978be40b3f91";
+      hash = "sha256-YvvgTue7q2+nHLfrBsYXWFZWhcQ16z3OYGnZ8Oq0H9U=";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -13944,12 +13945,12 @@ final: prev: {
 
   nvim-surround-wk = buildVimPlugin {
     pname = "nvim-surround-wk";
-    version = "1.0.0-unstable-2026-06-11";
+    version = "1.1.0-unstable-2026-10-17";
     src = fetchFromGitHub {
       owner = "gregorias";
       repo = "nvim-surround-wk";
-      rev = "d8f4058cab1f0a4805e0e9f7e1415607681265f6";
-      hash = "sha256-41RttsqCI9y3ID7h8tmlcRmNtA9WNjyKp9R7ISLghjQ=";
+      rev = "415424c89df7931102e63833eb6eccffbb31db2d";
+      hash = "sha256-WKTWWeaigJ7nmtU+UgHkLY9aWrVzjrIZooPzUyqF650=";
     };
     meta.homepage = "https://github.com/gregorias/nvim-surround-wk/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -14042,12 +14043,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-10-14";
+    version = "0.10.0-unstable-2026-10-19";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "ca581c3436fc2b236847f5b739ebc263739e5ca6";
-      hash = "sha256-2KMktps3gP0nkQDxbsWACbBQRhToEFbdIAeXyEirxAY=";
+      rev = "29212d826054bb2948fa9d3a99eca9bf6a050eb2";
+      hash = "sha256-AVEAmYYl94+Llyp63Sq1VRRJDruNBVmJRmKCIU9vorw=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -16732,12 +16733,12 @@ final: prev: {
 
   sonarqube-nvim = buildVimPlugin {
     pname = "sonarqube.nvim";
-    version = "0-unstable-2025-06-24";
+    version = "0-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "iamkarasik";
       repo = "sonarqube.nvim";
-      rev = "811bf8f46e0aa5ed9c9b5783aaf6f87640df553a";
-      hash = "sha256-GxXnfw+iKvcunFn+gM5zcknmc6KD5uDfbZEgDQ9bceY=";
+      rev = "a2fadbe7820826b6a5527e6b57f4c3eca15bb263";
+      hash = "sha256-a8XSouvBIPJHPs4hfclvbDSzsXsu0pWgZr6YFyBtPSA=";
     };
     meta.homepage = "https://github.com/iamkarasik/sonarqube.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -17251,12 +17252,12 @@ final: prev: {
 
   switch-vim = buildVimPlugin {
     pname = "switch.vim";
-    version = "0.3.0-unstable-2026-09-30";
+    version = "0.3.0-unstable-2026-10-18";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "switch.vim";
-      rev = "a824d660dc97db9798be1b7103b1114b6c3da13d";
-      hash = "sha256-buxCxNfvCA1NVfnZQNTp0COVdJsqGeiYHu9yafC55/E=";
+      rev = "70ad8c66c694c60e9d13342493f51d5b7dddc42d";
+      hash = "sha256-8P9lDQwT87I9d1bTvp0Shs7ssi6I223mlGmSuzH0PBQ=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/AndrewRadev/switch.vim/";
@@ -18389,12 +18390,12 @@ final: prev: {
 
   tmux-nvim = buildVimPlugin {
     pname = "tmux.nvim";
-    version = "0-unstable-2026-09-29";
+    version = "0-unstable-2026-10-16";
     src = fetchFromGitHub {
       owner = "aserowy";
       repo = "tmux.nvim";
-      rev = "8d79b15bc8f115c956f467788db58b827afd0764";
-      hash = "sha256-DVqCNcIxYt2rhdBAQHyzTEtJztT0EOWFQX+QiI4bk7I=";
+      rev = "c597dd163e6c0cc013e53c92f02218e1858dd27d";
+      hash = "sha256-Nec4gr6qQYzp1jcdZhdRHKKghRV2RAM7MOzE3MVPQoE=";
     };
     meta.homepage = "https://github.com/aserowy/tmux.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18446,12 +18447,12 @@ final: prev: {
 
   toggable-term-nvim = buildVimPlugin {
     pname = "toggable-term-nvim";
-    version = "0-unstable-2026-10-11";
+    version = "0-unstable-2026-10-16";
     src = fetchFromGitHub {
       owner = "sergioia-dev";
       repo = "toggable-term-nvim";
-      rev = "f16258898a1fe879ad69402edeb9915518cd691b";
-      hash = "sha256-Maco2xfRvwxCXHAZQ3bMdCbqhhOBHd+92tegEvgdrg0=";
+      rev = "4060f6a9d1bf384bd77930510abcceca1b968baf";
+      hash = "sha256-9vz/PO+ab1UzQ2DUo1MH/OwVYvWdUlYvbCMpF4q/kuo=";
     };
     meta.homepage = "https://github.com/sergioia-dev/toggable-term-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19191,12 +19192,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2026-10-01";
+    version = "0.14-unstable-2026-10-17";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "a2a66fd3c43144dad1fb15e9e99a7fcdb77707a3";
-      hash = "sha256-cU8rCdEO5McQA0Bm81HL+uNBqeHw174zcKlJ8Ry2EkM=";
+      rev = "04628e741dbbf4361abf55c5dbe856f23e126ddb";
+      hash = "sha256-j+0fBMNcOclhuhC1FGM1/0l5OnT99OyAhyI7WxWRGck=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.license = unfree;
@@ -20605,12 +20606,12 @@ final: prev: {
 
   vim-dadbod-manager-ui = buildVimPlugin {
     pname = "vim-dadbod-manager-ui";
-    version = "0-unstable-2026-10-13";
+    version = "0-unstable-2026-10-16";
     src = fetchFromGitHub {
       owner = "sergioia-dev";
       repo = "vim-dadbod-manager-ui";
-      rev = "af428003c97f733be565aa0c8a1e9ce66de415bc";
-      hash = "sha256-B6E3stJIDaEFCAU4QkgvL7WMCElwHfKdtzkcspibboE=";
+      rev = "89204d69589977a995a524c6fdb4ce049e9839bd";
+      hash = "sha256-EuxMSERVJCfFNXhWD1hvtq20ytpXj3rQOZq6Sn/pxbo=";
     };
     meta.homepage = "https://github.com/sergioia-dev/vim-dadbod-manager-ui/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -21487,12 +21488,12 @@ final: prev: {
 
   vim-gnupg = buildVimPlugin {
     pname = "vim-gnupg";
-    version = "2.7.1-unstable-2022-05-19";
+    version = "2.7.1-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "jamessan";
       repo = "vim-gnupg";
-      rev = "f9b608f29003dfde6450931dc0f495a912973a88";
-      hash = "sha256-B6hSEeNjJdDUDjM0DlmAxc3zRRcJz91//GPk6rCWn6I=";
+      rev = "026943e5722ba8c507ebd299522c2763a5e862e9";
+      hash = "sha256-4hK4lbIQPhNoPU72oR5UpV6R2ZI3eo9OXpNyc6HSvH0=";
     };
     meta.homepage = "https://github.com/jamessan/vim-gnupg/";
     meta.license = unfree;
@@ -22034,12 +22035,12 @@ final: prev: {
 
   vim-jack-in = buildVimPlugin {
     pname = "vim-jack-in";
-    version = "0-unstable-2025-01-27";
+    version = "0-unstable-2026-10-20";
     src = fetchFromGitHub {
       owner = "clojure-vim";
       repo = "vim-jack-in";
-      rev = "45e5293cff0802a51dbed31a9b0141b0f80e2952";
-      hash = "sha256-4kYY0jUv5U2i+G/29vPOZHqUX/cEQTWBo9pghRg9gIw=";
+      rev = "6fa90601f22d830e3c27883da045090674a1b855";
+      hash = "sha256-yzw3oN0h8xgsiAzgQAQQVtBbJKhfzBUMiNvteUKYx0w=";
     };
     meta.homepage = "https://github.com/clojure-vim/vim-jack-in/";
     meta.license = unfree;
@@ -22595,12 +22596,12 @@ final: prev: {
 
   vim-lsp-settings = buildVimPlugin {
     pname = "vim-lsp-settings";
-    version = "0.0.1-unstable-2026-10-15";
+    version = "0.0.1-unstable-2026-10-16";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "vim-lsp-settings";
-      rev = "d33977aad57dffe813219ab6dff8e3dbc15a7ba4";
-      hash = "sha256-mRDfOjMITxyQmHeXFg7NCaB3RA4KIGQa2QFYItfzvpI=";
+      rev = "83f6480823d7c2fdd0e2b38cbd50fe8d39f4741f";
+      hash = "sha256-qyrpMJo7bqrtUcfm9W5yYD93vCrvF1Z5/SO0WiirhfY=";
     };
     meta.homepage = "https://github.com/mattn/vim-lsp-settings/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -22721,12 +22722,12 @@ final: prev: {
 
   vim-matchtag = buildVimPlugin {
     pname = "vim-matchtag";
-    version = "0-unstable-2024-10-21";
+    version = "0-unstable-2026-10-20";
     src = fetchFromGitHub {
       owner = "leafOfTree";
       repo = "vim-matchtag";
-      rev = "1bd1d36d49c8d0448eca51fa3c4304ab83928ef5";
-      hash = "sha256-dO3+vS5tlpo+rqOAD8IPXNHPjCuhXkYgazGGj+V5R0I=";
+      rev = "aaa02bfe75da98a0b6889f04db46be4ce8011294";
+      hash = "sha256-A7veYelImHbpVduG6OhF1jnOAc17oNFuIDEu4L21WYQ=";
     };
     meta.homepage = "https://github.com/leafOfTree/vim-matchtag/";
     meta.license = unfree;
@@ -25239,12 +25240,12 @@ final: prev: {
 
   vim-vue-plugin = buildVimPlugin {
     pname = "vim-vue-plugin";
-    version = "2021_03_29-unstable-2023-10-05";
+    version = "2021_03_29-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "leafOfTree";
       repo = "vim-vue-plugin";
-      rev = "04c3fb20ed5096a983f71af204afba07cdfa6d6f";
-      hash = "sha256-9xbq2oirZSksIjZfPdvi/+Fy28c0huH2ppnt/f07R7M=";
+      rev = "18c1d17f599ccd32d571e345e0cd1bbcc17dcaa3";
+      hash = "sha256-LrIUY/LyR2Xdcvea6OHtD4Oq4gcZebLpK2b6tJTRDA0=";
     };
     meta.homepage = "https://github.com/leafOfTree/vim-vue-plugin/";
     meta.license = getLicenseFromSpdxId "Unlicense";
