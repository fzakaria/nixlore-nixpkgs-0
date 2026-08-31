From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vimPlugins: update on 2026-08-31
Date: Mon, 31 Aug 2026 09:40:58 +0000
Message-ID: <558315.patch.244972fd7622@nixpkgs.nixlore.dev>
In-Reply-To: <558315@nixpkgs.nixlore.dev>
References: <558315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558315/commits/244972fd7622add9afb2b7657d72d87656f06d37
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 96 +++++++++----------
 1 file changed, 48 insertions(+), 48 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d0d9bae38692..c46f9f223453 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -82,12 +82,12 @@ final: prev: {
 
   CopilotChat-nvim = buildVimPlugin {
     pname = "CopilotChat.nvim";
-    version = "4.7.4-unstable-2026-08-03";
+    version = "4.7.4-unstable-2026-08-30";
     src = fetchFromGitHub {
       owner = "CopilotC-Nvim";
       repo = "CopilotChat.nvim";
-      rev = "f5171b9575279995205fde6a6c06c2632bb0b9d9";
-      hash = "sha256-e5ln2rf9N923kpX3V5o+Yrwa4yRqODLm3NNe4eLO1Z8=";
+      rev = "004ced055d8db59561cfcddc5f141ccd8d5a033b";
+      hash = "sha256-QNrrXpvXS0vDI87nriVZlHkrLSkdcak3h2O54elj81c=";
     };
     meta.homepage = "https://github.com/CopilotC-Nvim/CopilotChat.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-08-27";
+    version = "0-unstable-2026-08-30";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "77d734dac7aa4f64a5b6b1062052be8f5aa7ff2f";
-      hash = "sha256-u5mWUlrrvz2FcmD8n8ufjzSGq8JFzj+i75rpKvNJtkc=";
+      rev = "2940d5e12f8797620cd47dca984d46119e1fa4b8";
+      hash = "sha256-X/MbGA9fFtm+qWBdDbOzs995d2hcuaBURrdMBQjrB9s=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -2325,12 +2325,12 @@ final: prev: {
 
   catppuccin-vim = buildVimPlugin {
     pname = "catppuccin-vim";
-    version = "0-unstable-2026-07-15";
+    version = "0-unstable-2026-08-31";
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "vim";
-      rev = "78c40a773e56d05e1c4e29216c45a483bdd67351";
-      hash = "sha256-xOf5PwhgVWwMGtJt+om9z0MULrMLoO6AmaJ/G/vWGrk=";
+      rev = "ee7d87e1c3f753069dae41df139f7d3fd914f7e9";
+      hash = "sha256-9tDBx9FpkvdX/Y5vB8OXAqukp6826k4W0LF9s66X6kg=";
     };
     meta.homepage = "https://github.com/catppuccin/vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -2646,12 +2646,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-06-19";
+    version = "0-unstable-2026-08-31";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "22859d754b5de738cfe9945e0910729f63deefd0";
-      hash = "sha256-HOA8bi+qngLoeicN8DTsgY3r37FMJQ8psyuTXjVd7TY=";
+      rev = "d57992e6873dce723b249f8dcef02b1eb90283ef";
+      hash = "sha256-H2x9poK90vRdEBnI7xKGq4E7c4shCEhAHMVjiun6zTQ=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -3499,12 +3499,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-08-25";
+    version = "0.0.82-unstable-2026-08-28";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "b45989047af149714636e9710280b4b69a4dc033";
-      hash = "sha256-EzKr27sE7RVWX1SFyio8TFK1mNckV19rvZne1by2IQE=";
+      rev = "5e8b50583c8d9b630acfef041a279523f16dd37f";
+      hash = "sha256-D4u/LdhXJ0p8uerzETQw/gSMqgAlbvT9awzGzCRJZwA=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4214,12 +4214,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-08-27";
+    version = "0-unstable-2026-08-31";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "a4b9a9b506fe5cb4dbb0877a20be883584869fb3";
-      hash = "sha256-I+tT807cj8B8OSSmLnlQdpDZVqQ38hQg2ccuGskWCIs=";
+      rev = "e3a961e4c602ddd55a47cea2ac03c3f233e06f18";
+      hash = "sha256-x4xkYckX0SY3JtbWSKRoUwdMq0EG93tjlFBKK+ixaDs=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -8097,12 +8097,12 @@ final: prev: {
 
   iron-nvim = buildVimPlugin {
     pname = "iron.nvim";
-    version = "0-unstable-2026-07-27";
+    version = "0-unstable-2026-08-30";
     src = fetchFromGitHub {
       owner = "Vigemus";
       repo = "iron.nvim";
-      rev = "c7f8047d964fb155a701b7c860fa3d4143d713c5";
-      hash = "sha256-E9Jwx8jSd9dyQWB2Z1QMIGBQU3PuaL5RMGpui9gHjQI=";
+      rev = "1ad44e4e82ad31b7df1cdb7f154c707bfd0d303c";
+      hash = "sha256-59+/yLkvBsAVmYt7HfQYn0A2oPAewAQcNx3XneyKVaQ=";
     };
     meta.homepage = "https://github.com/Vigemus/iron.nvim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -8755,11 +8755,11 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "0-unstable-2026-08-25";
+    version = "0-unstable-2026-08-30";
     src = fetchgit {
       url = "https://codeberg.org/andyg/leap.nvim/";
-      rev = "5db34d1a302ef18bc819dc8a38011abe29dae229";
-      hash = "sha256-sYzo66Gwv+cyou7LhnPrFlqSGylOHg49YYUyjQBaRh4=";
+      rev = "a2e74dbddab5734f022897e224f301e5dfb31950";
+      hash = "sha256-yLWMdx2XOHrvms/0eq1RyV05m/vU6HknVX3GktzZmNc=";
     };
     meta.homepage = "https://codeberg.org/andyg/leap.nvim/";
     meta.license = unfree;
@@ -9551,12 +9551,12 @@ final: prev: {
 
   luvit-meta = buildVimPlugin {
     pname = "luvit-meta";
-    version = "0-unstable-2026-03-02";
+    version = "0-unstable-2026-08-29";
     src = fetchFromGitHub {
       owner = "Bilal2453";
       repo = "luvit-meta";
-      rev = "cc9b2d412d2fbd30b94a70cfc214c2a3be27a0a2";
-      hash = "sha256-7fkB4w28W5aY/tJEvldgU1aL3wkcpf4/qX0Yc9ISv+A=";
+      rev = "7edcd52ac6f2acc2f83f0cc27ac989a142408fbf";
+      hash = "sha256-FlPEJxpTFiea8kBH8mDGu9F/m+CfvyCYZb87n3CyWV4=";
     };
     meta.homepage = "https://github.com/Bilal2453/luvit-meta/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11190,12 +11190,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-08-22";
+    version = "1.4.0-unstable-2026-08-30";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "93dc1293afc97c03ff7fecef654ba6d13e7e9f7e";
-      hash = "sha256-ixpdG8kxUOELP00mBTsXmpz6P6vXBpBXBDUNgW3+Qj0=";
+      rev = "65bde38ca9e19f1886e7a56f778c74f5b055ce7c";
+      hash = "sha256-cASWqFJxoAoO1h5Pid1AC0h4DBPcPir2KCBo7TZ8QIw=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -13636,12 +13636,12 @@ final: prev: {
 
   nvim-rg = buildVimPlugin {
     pname = "nvim-rg";
-    version = "0-unstable-2026-08-14";
+    version = "0-unstable-2026-08-28";
     src = fetchFromGitHub {
       owner = "duane9";
       repo = "nvim-rg";
-      rev = "88f6f150777275ba42d8bf163bd5349503bf91e5";
-      hash = "sha256-c+BKdVs9qGR38mcToEjszY1AiADM9S7H43K2Mh2fJjQ=";
+      rev = "c6e999958b01ed6264cce99c6622d94de98aa879";
+      hash = "sha256-YwjHbtm04Q5CoqaTfmdf7Vxdpet2lZJUh1sQqdfCJnk=";
     };
     meta.homepage = "https://github.com/duane9/nvim-rg/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -13916,12 +13916,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-08-23";
+    version = "0.10.0-unstable-2026-08-29";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "8b98b4470eb326f1c7b50dae79f8c963568e5720";
-      hash = "sha256-u+ESawp6hRUPYmgY+VVW3KpxhymC0Cy9ehgamRGXWSo=";
+      rev = "857651fce37eba032ebe28f3a206283cdc65c45a";
+      hash = "sha256-j9lkQPHw1tv4yZgmmGey+7tUpsWw1FBUzpfMfjCARco=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14378,12 +14378,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "0-unstable-2026-08-24";
+    version = "0-unstable-2026-08-28";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "37a416818c61bd2d150498e2f601744e5329e2eb";
-      hash = "sha256-gkb8jaSkxR7GumWtkD78zx9vtHPSgieoIUhDQgqTb1o=";
+      rev = "af2411604b51cb4a0f3e2de50b1b7cacc2581c48";
+      hash = "sha256-+99/ZSM+t+sQMLo1STpgoGsPZcR2SXnUOxYQ093cMYw=";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16453,12 +16453,12 @@ final: prev: {
 
   smart-splits-nvim = buildVimPlugin {
     pname = "smart-splits.nvim";
-    version = "2.1.0-unstable-2026-08-22";
+    version = "2.1.0-unstable-2026-08-29";
     src = fetchFromGitHub {
       owner = "mrjones2014";
       repo = "smart-splits.nvim";
-      rev = "5e92431aa7f5e618c2f6825f682df6d94f6e0a02";
-      hash = "sha256-BoFfH4a5I8XnC8OIrXP+y6cp9+N+iPY9PbpcUk4VzQg=";
+      rev = "0ab2e4928dc867dfea3ff1da186e69f289d8a532";
+      hash = "sha256-bll6wUkGrk3xJfNXR1Hvpb9s0B7vAQQoesBJZgYmfgg=";
     };
     meta.homepage = "https://github.com/mrjones2014/smart-splits.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19052,12 +19052,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2026-07-28";
+    version = "0.14-unstable-2026-08-30";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "a93d10915df36dfe92ff911b303f73bd9f0d780c";
-      hash = "sha256-DYRnX9IqzrNYixqA1+/OdmCbXypMk+oZY/Pr7Jy/WEk=";
+      rev = "3df67889c50bba3f12e25784c89f61f7f90b03b7";
+      hash = "sha256-rxygWPcCnIHA1N0J8M2S6Pl7Vx7OdsHUxIGDRvQ5i24=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.license = unfree;
@@ -21026,12 +21026,12 @@ final: prev: {
 
   vim-floaterm = buildVimPlugin {
     pname = "vim-floaterm";
-    version = "0-unstable-2026-08-25";
+    version = "0-unstable-2026-08-28";
     src = fetchFromGitHub {
       owner = "voldikss";
       repo = "vim-floaterm";
-      rev = "b6cb65ef9c8db5c16c3f9ba10959989f2db10575";
-      hash = "sha256-6UuWI4kTKf8HHuZoiIGx5hRM7KTaDTaYhHE7p9Ta46I=";
+      rev = "7712701c5d20a0f9c935fbc2a6334083ce89b558";
+      hash = "sha256-t9XI0REUPz3P0b7L6BPWIliU23uoETxeUtELCZiNIuE=";
     };
     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     meta.license = getLicenseFromSpdxId "MIT";
