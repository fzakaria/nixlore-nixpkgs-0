From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins: update on 2026-04-30
Date: Thu, 30 Apr 2026 20:02:39 +0000
Message-ID: <515154.patch.47b74a5846be@nixpkgs.nixlore.dev>
In-Reply-To: <515154@nixpkgs.nixlore.dev>
References: <515154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515154/commits/47b74a5846be05e17df01ebeb8d0be20b39c910f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 240 +++++++++---------
 1 file changed, 120 insertions(+), 120 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e002cff784e5..60d2229c809b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -443,12 +443,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-04-24";
+    version = "0-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "c3709d579066ab8f9600f5b76ade2da5042ec1ac";
-      hash = "sha256-4oaaUvc0VFfAb7QR4biBjXkksZuERyZmiuNACbeR89g=";
+      rev = "6db1246640e9e1bdf8a1d1f6d27a940fc0a572d5";
+      hash = "sha256-atJxcg6SOH/YAgnPQ6ITzPLQUkNqQQ0zz9NMH2o4m0U=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
@@ -1257,12 +1257,12 @@ final: prev: {
 
   asynctasks-vim = buildVimPlugin {
     pname = "asynctasks.vim";
-    version = "0-unstable-2025-09-26";
+    version = "0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "skywind3000";
       repo = "asynctasks.vim";
-      rev = "f1460492579831dfd4df85513ca0b41622c1a0c8";
-      hash = "sha256-kUz6b1f7ooT5NjYotRCjSP07P7ZO/tsZA+tXcuz3WT4=";
+      rev = "14892013f671614afae315f91ed5ef700334e773";
+      hash = "sha256-RsZ8NjOH4j4m9gO4PiQCJVzdatvhiveoSL2gESaon/8=";
     };
     meta.homepage = "https://github.com/skywind3000/asynctasks.vim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -1565,12 +1565,12 @@ final: prev: {
 
   barbar-nvim = buildVimPlugin {
     pname = "barbar.nvim";
-    version = "1.9.1-unstable-2025-12-02";
+    version = "1.9.1-unstable-2026-04-28";
     src = fetchFromGitHub {
       owner = "romgrk";
       repo = "barbar.nvim";
-      rev = "539d73def39c9172b4d4d769f14090e08f37b29d";
-      hash = "sha256-vhoqeTU/1tw1dj5o5rmUhqpSBFPPjOfp3TZnjMtnMQ8=";
+      rev = "a4bef5b4fc1f064f2f673172252028eae18191c9";
+      hash = "sha256-D2/zgmi+dgq8w00ZdPDbppaPaXi/AYNnDOyYMG7nJ5I=";
     };
     meta.homepage = "https://github.com/romgrk/barbar.nvim/";
     meta.license = lib.licenses.unfree;
@@ -1719,12 +1719,12 @@ final: prev: {
 
   bitbake = buildVimPlugin {
     pname = "bitbake";
-    version = "6.0_M3";
+    version = "4.0.35";
     src = fetchFromGitHub {
       owner = "openembedded";
       repo = "bitbake";
-      tag = "yocto-6.0_M3";
-      hash = "sha256-nOnNIXRUxsYNaEBhWuzCMTg37C9/S4ekxNbCpvBe+TU=";
+      tag = "yocto-4.0.35";
+      hash = "sha256-Dm+k84uBWAbHIRc2Wqqqk9f4V0J7Cl67TrShWBb1tiY=";
     };
     meta.homepage = "https://github.com/openembedded/bitbake/";
     meta.license = lib.licenses.unfree;
@@ -2502,12 +2502,12 @@ final: prev: {
 
   claudecode-nvim = buildVimPlugin {
     pname = "claudecode.nvim";
-    version = "0.3.0-unstable-2026-03-04";
+    version = "0.3.0-unstable-2026-04-27";
     src = fetchFromGitHub {
       owner = "coder";
       repo = "claudecode.nvim";
-      rev = "432121f0f5b9bda041030d1e9e83b7ba3a93dd8f";
-      hash = "sha256-r8hAUpSsr8zNm+av8Mu5oILaTfEsXEnJmkzRmvi9pF8=";
+      rev = "102d835c964069c9c5e37abaf05ae4f9c3ee6f00";
+      hash = "sha256-h8wYaWBKjKrb7hYYKYs5yUS5RI0JVFo8Emcy99YK6Qw=";
     };
     meta.homepage = "https://github.com/coder/claudecode.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -2586,12 +2586,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-04-09";
+    version = "0-unstable-2026-04-28";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "bac6ba2354a52c61f731c751cdb0f4e24669bf0d";
-      hash = "sha256-qHWyDd7/hm/t5IX8gaP6VPWEJ6M3uACP6SKJpvKpX58=";
+      rev = "f9a3eb2be0b8148df470244e5c25aede3a3a28a5";
+      hash = "sha256-WJx/BYvYQDYL+/0ROXi4lzjaEcDOHSc+73qEIXxYuPI=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "GPL-3.0-only";
@@ -2893,12 +2893,12 @@ final: prev: {
 
   cmp-fuzzy-path = buildVimPlugin {
     pname = "cmp-fuzzy-path";
-    version = "0-unstable-2024-01-17";
+    version = "0-unstable-2026-04-27";
     src = fetchFromGitHub {
       owner = "tzachar";
       repo = "cmp-fuzzy-path";
-      rev = "9953c11a2510a04111b7b152cf50ae1e83f00798";
-      hash = "sha256-hJakGmszuJnPIcqrDSNAmm2x1c7ra+qUMEdoKrUop+w=";
+      rev = "c94176cda6b5d93d102634fc5fb94dda1018685d";
+      hash = "sha256-zCYhLxKPF6uR/U06IkD0qe1FJsfp3wBUFq9pFHC7CfM=";
     };
     meta.homepage = "https://github.com/tzachar/cmp-fuzzy-path/";
     meta.license = lib.licenses.unfree;
@@ -3439,12 +3439,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-04-24";
+    version = "0.0.82-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "0568d11f5cb0e38aa18f28621feacbe5af473076";
-      hash = "sha256-rpvtxc4hz/s9nJ1OmasL4ZwRCSrmr5MAIu3cwUUPOik=";
+      rev = "e682a2e0cef815b49b3bb79a0c6d0a430c8116c8";
+      hash = "sha256-dSylKvIZhZjM/5ORCrs3+yROiIIg3fTGnchFK2i2bJY=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = lib.licenses.unfree;
@@ -4182,12 +4182,12 @@ final: prev: {
 
   csharpls-extended-lsp-nvim = buildVimPlugin {
     pname = "csharpls-extended-lsp.nvim";
-    version = "0.3.0-unstable-2026-04-08";
+    version = "0.3.0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "Decodetalkers";
       repo = "csharpls-extended-lsp.nvim";
-      rev = "1480abcafab446a3f66eb026faabe25b8412fc5f";
-      hash = "sha256-90Lt+xJn0YhDO6bzFWE6gXdJPwJkW2Jfl6H6gxqlmew=";
+      rev = "be8093d19af1538aad9ee77dc5589e55b083967a";
+      hash = "sha256-MDr3n9LaQ/YTHD7egDohQ7YmT2+itWXNoMLigmZp3KQ=";
     };
     meta.homepage = "https://github.com/Decodetalkers/csharpls-extended-lsp.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -4532,12 +4532,12 @@ final: prev: {
 
   ddc-ui-native = buildVimPlugin {
     pname = "ddc-ui-native";
-    version = "0-unstable-2025-08-30";
+    version = "0-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "ddc-ui-native";
-      rev = "8c33fb2336a586b33854903e3096095780657ad1";
-      hash = "sha256-fWJDl/MdW3Ce99sqs60Cp6OghnGfsQFmIkOTDkAT9yw=";
+      rev = "4f409fc24e0c1ce2a99a2c055b6a216feef2f076";
+      hash = "sha256-hMsOqJ8Db2W15Z73jQDldwkRBbaI5p8gap8UqgKRNiY=";
     };
     meta.homepage = "https://github.com/Shougo/ddc-ui-native/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -5332,12 +5332,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-04-24";
+    version = "0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "8ae591fd0f3bf7b688c802918bd64f7956f939b9";
-      hash = "sha256-iKCH3jKq5OaisG2txI5TgYYC3nQTAIn8E67v1XP/LUQ=";
+      rev = "cccd08c1e86f4952cbab1e27a2bd54c7251b28de";
+      hash = "sha256-YiI+tSLCKQR1oTzUXHp7B82nFc2/0x+5pDc0AzkG/m0=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -5837,12 +5837,12 @@ final: prev: {
 
   firenvim = buildVimPlugin {
     pname = "firenvim";
-    version = "0.2.16-unstable-2026-04-23";
+    version = "0.2.16-unstable-2026-04-28";
     src = fetchFromGitHub {
       owner = "glacambre";
       repo = "firenvim";
-      rev = "69d3411d08d35bb9b3e84b9deaff4b9b078a30e3";
-      hash = "sha256-j1M41XD8gLMqXJK5Pk+yu6IbsUnRagyzlKM9nQ1ozp0=";
+      rev = "899206da6ec88e476d3f96df5e5ef48e37dc87d2";
+      hash = "sha256-xjiGO4B6YHRAau69Y6RdOXPTJg3sCt0kVLjw4uwDqc0=";
     };
     meta.homepage = "https://github.com/glacambre/firenvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "GPL-3.0-only";
@@ -6958,12 +6958,12 @@ final: prev: {
 
   guihua-lua = buildVimPlugin {
     pname = "guihua.lua";
-    version = "0.1-unstable-2026-04-10";
+    version = "0.1-unstable-2026-04-28";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "guihua.lua";
-      rev = "d178056728548ed8a99cce94de47b7500bd6889a";
-      hash = "sha256-GkSUwoDHFu615eTRaN2hjZJPxWe+77JqO8mEJ2YsIgw=";
+      rev = "7c364432c2f9153ed068f4eab1989edd9f3fd302";
+      hash = "sha256-rgxqLQf7psUtXwnFOiDBt6CpMyaAMdz2pg3PKj12IzE=";
     };
     meta.homepage = "https://github.com/ray-x/guihua.lua/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -8486,11 +8486,11 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "0-unstable-2026-04-26";
+    version = "0-unstable-2026-04-27";
     src = fetchgit {
       url = "https://codeberg.org/andyg/leap.nvim/";
-      rev = "37605b63757d633a6cc70b7d65b932eafdbeedcf";
-      hash = "sha256-fkm0Nyyhc9GF7DWUpQShtZeKnYZm99pML8Y+y0FyDts=";
+      rev = "156c71aabb68d520c6269db4103c8e5580e3ea67";
+      hash = "sha256-aV5v7YECkcjdjw07l65yJaDQsxZJHNoGb6U1ZKHWJ9k=";
     };
     meta.homepage = "https://codeberg.org/andyg/leap.nvim/";
     meta.license = lib.licenses.unfree;
@@ -8499,12 +8499,12 @@ final: prev: {
 
   leetcode-nvim = buildVimPlugin {
     pname = "leetcode.nvim";
-    version = "0.3.1-unstable-2025-09-21";
+    version = "0.3.1-unstable-2026-04-28";
     src = fetchFromGitHub {
       owner = "kawre";
       repo = "leetcode.nvim";
-      rev = "fdd3f91800b3983e27bc9fcfb99cfa7293d7f11a";
-      hash = "sha256-PqfDPTKiM64tIi/BSQKDsE5rjmmuDHcBB91I3dZ4El8=";
+      rev = "4e8b3683940a8377379ce9398e7f329e3560b42c";
+      hash = "sha256-82ppJQURAJcffgWwPHjrU9hROIKgk1hVITxNTzGtY5o=";
     };
     meta.homepage = "https://github.com/kawre/leetcode.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -9423,12 +9423,12 @@ final: prev: {
 
   mason-nvim = buildVimPlugin {
     pname = "mason.nvim";
-    version = "2.2.1-unstable-2026-04-21";
+    version = "2.2.1-unstable-2026-04-27";
     src = fetchFromGitHub {
       owner = "mason-org";
       repo = "mason.nvim";
-      rev = "12ddd182d9efbdc848b540f16484a583d52da0fb";
-      hash = "sha256-Oq93aLhK/fowReSAeg9nnXnLrpTpBek0j5uNX1FW1Vs=";
+      rev = "cb8445f8ce85d957416c106b780efd51c6298f89";
+      hash = "sha256-36u0h+nepjUub1tz5Cfw7GAUL14aMCg4hGFK5w3ZZBw=";
     };
     meta.homepage = "https://github.com/mason-org/mason.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
@@ -10921,12 +10921,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-04-24";
+    version = "3.0.0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "792c139da736230855e8341ebe6175bb6eb8268b";
-      hash = "sha256-FdlR0Mdb4NraIfkLRcElar1JMLx7ZXjMd+ye9gmm0zA=";
+      rev = "88000e7e60177558d1b428a0d561c92e5d81341e";
+      hash = "sha256-g8L1o0qf8COCuvA6tD2zGwhNm1dyxdzHD5fg7THnOe0=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -11274,12 +11274,12 @@ final: prev: {
 
   neotest-haskell = buildVimPlugin {
     pname = "neotest-haskell";
-    version = "4.0.0";
+    version = "4.1.0";
     src = fetchFromGitHub {
       owner = "MrcJkb";
       repo = "neotest-haskell";
-      tag = "v4.0.0";
-      hash = "sha256-TcgTCMgGukHx5mGBoxj8RyzreNFXEBNVCehgMc7q6gY=";
+      tag = "v4.1.0";
+      hash = "sha256-pYNxBczQMUgFibHFpcWAdf4FndGKnxmbWdmFW6Gs2Lw=";
     };
     meta.homepage = "https://github.com/MrcJkb/neotest-haskell/";
     meta.license = lib.meta.getLicenseFromSpdxId "GPL-2.0-only";
@@ -11819,12 +11819,12 @@ final: prev: {
 
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
-    version = "0-unstable-2026-04-11";
+    version = "0-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "tamago324";
       repo = "nlsp-settings.nvim";
-      rev = "bf56ac18a62c0c5c2596653c20bbe18d1d4ec9a6";
-      hash = "sha256-hikO7bpr6QGChbNbNUoQQucMYEW35D3+8o2XXltXo9g=";
+      rev = "cb11c522a0e7e8e9c59d678bed44f9f590c8e938";
+      hash = "sha256-Ep4HOpjQj8b0FbI25d8Iu8mQTupP8NyKqcqRT6uHxhU=";
     };
     meta.homepage = "https://github.com/tamago324/nlsp-settings.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -11903,12 +11903,12 @@ final: prev: {
 
   none-ls-nvim = buildVimPlugin {
     pname = "none-ls.nvim";
-    version = "0-unstable-2026-04-24";
+    version = "0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "none-ls.nvim";
-      rev = "8cd333aa66e08492d891bdad272208a620cb93a3";
-      hash = "sha256-Yn9j7tfTvtNH1WPJn3N41jvfUKhzB8YSBS0u7kFHMyE=";
+      rev = "241ff8214b4ec051eb51e74a61ff729c0271b429";
+      hash = "sha256-tplnARSDuc9dkaai6/rm2kS+5jTWmVQXWvJ+Ij9HmQs=";
     };
     meta.homepage = "https://github.com/nvimtools/none-ls.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "Unlicense";
@@ -12823,12 +12823,12 @@ final: prev: {
 
   nvim-lightbulb = buildVimPlugin {
     pname = "nvim-lightbulb";
-    version = "1.0.0-unstable-2026-04-02";
+    version = "1.0.0-unstable-2026-04-27";
     src = fetchFromGitHub {
       owner = "kosayoda";
       repo = "nvim-lightbulb";
-      rev = "e974b1a93c917c840545f51b9a66cfd72c520522";
-      hash = "sha256-WHJ/MV4xKl4Unpxyxxj5j9qbxE0gP0pWe6eVXB4CGvg=";
+      rev = "b8c08c5f3b1586dfcdd9f34d7d54fe6982e01ac9";
+      hash = "sha256-F7JAGcinAcJmTmcbYQe5zboHwgLRbZMOYeSK/A6bqe8=";
     };
     meta.homepage = "https://github.com/kosayoda/nvim-lightbulb/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -12990,12 +12990,12 @@ final: prev: {
 
   nvim-metals = buildVimPlugin {
     pname = "nvim-metals";
-    version = "0.10.x-unstable-2026-04-25";
+    version = "0.10.x-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "scalameta";
       repo = "nvim-metals";
-      rev = "b914d3b963582109371d0949424c3cc6758d99b8";
-      hash = "sha256-exQY3LwMfQP/2nE7Y2l0bwelduLQO/1i1I3RElmmKkc=";
+      rev = "4cc98f07ec96bb748a8796831767538e0e4f9be4";
+      hash = "sha256-uXmLZMbJKUFua9Jg/LYJ9dGRz+QF+nw7Nz5n6uaGSdQ=";
     };
     meta.homepage = "https://github.com/scalameta/nvim-metals/";
     meta.license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
@@ -14068,12 +14068,12 @@ final: prev: {
 
   omnisharp-extended-lsp-nvim = buildVimPlugin {
     pname = "omnisharp-extended-lsp.nvim";
-    version = "0-unstable-2026-04-24";
+    version = "0-unstable-2026-04-26";
     src = fetchFromGitHub {
       owner = "Hoffs";
       repo = "omnisharp-extended-lsp.nvim";
-      rev = "66a003874ca0539b91cb84876080d6200c796aa7";
-      hash = "sha256-la0mFk+CHo669/vJ+fe+nAyEPN5BCtkdHSN0fttHi9o=";
+      rev = "51e407a46ddb15e49727139b5b1ae3650cd6a069";
+      hash = "sha256-g7f0A6spV7blMHtiX4PP76Z6uB18R/f+p2nOdUeMGG0=";
     };
     meta.homepage = "https://github.com/Hoffs/omnisharp-extended-lsp.nvim/";
     meta.license = lib.licenses.unfree;
@@ -14222,12 +14222,12 @@ final: prev: {
 
   opencode-nvim = buildVimPlugin {
     pname = "opencode.nvim";
-    version = "0.7.0";
+    version = "0.8.0";
     src = fetchFromGitHub {
       owner = "nickjvandyke";
       repo = "opencode.nvim";
-      tag = "v0.7.0";
-      hash = "sha256-A9uhcU1Wm4yDnaON8j6KVe7ahdKIkzW3cZwZK93RNew=";
+      tag = "v0.8.0";
+      hash = "sha256-w17WExduvXd063RO/a9pY0Gb/nCjxFr5LLCgItuQ4oY=";
     };
     meta.homepage = "https://github.com/nickjvandyke/opencode.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -14657,12 +14657,12 @@ final: prev: {
 
   pi-nvim = buildVimPlugin {
     pname = "pi.nvim";
-    version = "0-unstable-2026-04-22";
+    version = "0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "pablopunk";
       repo = "pi.nvim";
-      rev = "9a4425e3e601e7387b32065d78b812bc7d5603ad";
-      hash = "sha256-e5LLscgEBuZHIfi+clojp9vfiofvXdU5C7BuhQB7vfw=";
+      rev = "6e86a704ed6ff488fda78b64f4e564d6ee620785";
+      hash = "sha256-o5S7x1VWWQ2BnhthbVMndC2w4fnjc1h41gP/HUv4TV4=";
     };
     meta.homepage = "https://github.com/pablopunk/pi.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -14882,12 +14882,12 @@ final: prev: {
 
   project-nvim = buildVimPlugin {
     pname = "project.nvim";
-    version = "3.2.2-1";
+    version = "3.3.1-1";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "project.nvim";
-      tag = "v3.2.2-1";
-      hash = "sha256-4ADgE8WF5xw7tHqNl6F3JbFj1QHF6LBIzcujeclpxIE=";
+      tag = "v3.3.1-1";
+      hash = "sha256-AT1Yfw6QyL+GKNicItK1oD1mQyCqH8CyyIm9LQtG0Ic=";
     };
     meta.homepage = "https://github.com/DrKJeff16/project.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
@@ -15260,12 +15260,12 @@ final: prev: {
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "0-unstable-2026-04-21";
+    version = "0-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "f06ac3d457128f9d512103399b367c4be49a2421";
-      hash = "sha256-mZC2N8Udvep75/FeSRn2ZmEmE2/SNxFHw+W5QJHduLw=";
+      rev = "f75049d4564d96f66dc3cd79207d0ad6ea42c668";
+      hash = "sha256-Y0nVzrJTbtT5Su2LUVaYtFrxiIAW4tj+9HLDH9R0LQ4=";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -15358,12 +15358,12 @@ final: prev: {
 
   render-markdown-nvim = buildVimPlugin {
     pname = "render-markdown.nvim";
-    version = "8.12.0-unstable-2026-04-21";
+    version = "8.12.0-unstable-2026-04-26";
     src = fetchFromGitHub {
       owner = "MeanderingProgrammer";
       repo = "render-markdown.nvim";
-      rev = "d67113f11384c0dad96fced2f7b91f1fc811e97f";
-      hash = "sha256-c+2KzCACUnb/RkkLsI9uxvJNLP0PDgmuPSUlO/XgGBw=";
+      rev = "3f3eea97b80839f629c951ca660ffd125bfa5b34";
+      hash = "sha256-dh4gBQVRTa1DgOvKN8NFMQ9e1E8rbrkTvlJH9nN9S6Y=";
     };
     meta.homepage = "https://github.com/MeanderingProgrammer/render-markdown.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -15485,12 +15485,12 @@ final: prev: {
 
   rose-pine = buildVimPlugin {
     pname = "rose-pine";
-    version = "3.0.2-unstable-2026-04-09";
+    version = "3.0.2-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "rose-pine";
       repo = "neovim";
-      rev = "9504524e5ed0e326534698f637f9d038ba4cd0ee";
-      hash = "sha256-e481yg0oMqY4PTEZwK1CbcJIsXN6YfBixFhx2Ab0mFg=";
+      rev = "6a961effd67f6130d36df6d1c05c48c739796dd2";
+      hash = "sha256-Jf5jycFdPGugGjGH36owtD+27qptBDjADiam2KxQ/L4=";
     };
     meta.homepage = "https://github.com/rose-pine/neovim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -17717,12 +17717,12 @@ final: prev: {
 
   tiny-glimmer-nvim = buildVimPlugin {
     pname = "tiny-glimmer.nvim";
-    version = "0-unstable-2026-04-16";
+    version = "0-unstable-2026-04-27";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-glimmer.nvim";
-      rev = "1f1f26d84882b6f216cbeba548f2359c2118a876";
-      hash = "sha256-DccGp/CzBxLszWVqfZLl/NRm82FKsLQ8Z7j286PB2i8=";
+      rev = "cc285167914e947fc130523d02927fdaf24636a6";
+      hash = "sha256-oRdeegElffDVtvv87z7z4fJH/ScTFz0wXz9sevTq10s=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-glimmer.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -17971,12 +17971,12 @@ final: prev: {
 
   treewalker-nvim = buildVimPlugin {
     pname = "treewalker.nvim";
-    version = "0-unstable-2026-04-25";
+    version = "0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "aaronik";
       repo = "treewalker.nvim";
-      rev = "3680d19fc275f275352e9a3c05f3ec5079dfc0a7";
-      hash = "sha256-envD+jTgIOMrIcmX8a1cSl01YotsbZPobTadavvnK2Q=";
+      rev = "ba74c5ec8bd128297170476d56389125ecb23799";
+      hash = "sha256-bbvJ1Ym1bf4SKdn9KjXo3NXwQ9u+ksT8nZkC63iYR2s=";
     };
     meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -19009,12 +19009,12 @@ final: prev: {
 
   vim-airline = buildVimPlugin {
     pname = "vim-airline";
-    version = "0.11-unstable-2026-04-22";
+    version = "0.11-unstable-2026-04-27";
     src = fetchFromGitHub {
       owner = "vim-airline";
       repo = "vim-airline";
-      rev = "f6d9cc6b4a1f0a4f7a1c33bc7997cf446b6d77ba";
-      hash = "sha256-gHdp2+Vd0AITx/0LSrwPRM6zOhhCyl0uMe8hS2IHnRc=";
+      rev = "6e09d725c20445f79922697c226cc91086d565e2";
+      hash = "sha256-WtHcYqgctGT4F1sjZqaFjLfkkcw5HwJpNs7B2U+TfqY=";
     };
     meta.homepage = "https://github.com/vim-airline/vim-airline/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -20073,12 +20073,12 @@ final: prev: {
 
   vim-dirvish = buildVimPlugin {
     pname = "vim-dirvish";
-    version = "1.0-unstable-2025-11-14";
+    version = "1.0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "justinmk";
       repo = "vim-dirvish";
-      rev = "6be56227a4207c93cd8b607f52f567a1e13dddb1";
-      hash = "sha256-22wI5qKpkwHZZdA75cDHD18TeinbnElyLN1x7kO6GDY=";
+      rev = "9525f46ccbf2dd585523fe3e3b72151554df3a42";
+      hash = "sha256-Ww6Rl1tdv9t1TExAjqtYz88BiN1V2t+TBXyoGSzvxsg=";
     };
     meta.homepage = "https://github.com/justinmk/vim-dirvish/";
     meta.license = lib.licenses.unfree;
@@ -20983,12 +20983,12 @@ final: prev: {
 
   vim-habamax = buildVimPlugin {
     pname = "vim-habamax";
-    version = "0-unstable-2026-04-16";
+    version = "0-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "habamax";
       repo = "vim-habamax";
-      rev = "20f89dedde764c7026254359a3aa0507bb0174f3";
-      hash = "sha256-vqrYsCDKz1c0uLsaCcwpG0dS+ipVNRZknsC+3i7kICI=";
+      rev = "c944829d55e41f4572261ed6e758a25c9ca33b90";
+      hash = "sha256-734j4UeqUU8PxEn8gI7Q5opC01+NM0lE1ePQqJrRtIA=";
     };
     meta.homepage = "https://github.com/habamax/vim-habamax/";
     meta.license = lib.licenses.unfree;
@@ -23449,12 +23449,12 @@ final: prev: {
 
   vim-sexp = buildVimPlugin {
     pname = "vim-sexp";
-    version = "0-unstable-2026-04-25";
+    version = "0-unstable-2026-04-26";
     src = fetchFromGitHub {
       owner = "guns";
       repo = "vim-sexp";
-      rev = "fdebfbb355fa3cd86dc7e31a337b44ca335dd4c4";
-      hash = "sha256-8krfygk3/EF0ZoVeNrYH6klPcPIaasPScr4iKO593XM=";
+      rev = "983019354917f317ca7a39625a13e08f1a3e499c";
+      hash = "sha256-a5z/nUL7WNPY7Sd8oQJzIYZhn8yieBhmFGS/9X12w7w=";
     };
     meta.homepage = "https://github.com/guns/vim-sexp/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -23770,12 +23770,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2026-04-11";
+    version = "0.5.2-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "3aaad17ca9f8e8a9e299db481fbf653e796d334e";
-      hash = "sha256-HFl8cMKza+X4Aeu3q6jIzslatYplUBthlK95QrxPTN8=";
+      rev = "6fab3521a18b2a3ba3ad59cbad5c05e1e0e9744d";
+      hash = "sha256-FiaQLxqANOOwTdlZgRSxrD0uCJHA5zHDnnrurctMFW8=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -25044,12 +25044,12 @@ final: prev: {
 
   vimwiki = buildVimPlugin {
     pname = "vimwiki";
-    version = "2024.01.24-unstable-2024-10-14";
+    version = "2024.01.24-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "vimwiki";
       repo = "vimwiki";
-      rev = "72792615e739d0eb54a9c8f7e0a46a6e2407c9e8";
-      hash = "sha256-O85nZUWxIKm0gFILAkWH9WqfVcEbnbxR56grqMmum3A=";
+      rev = "a54a3002e229c4b43d69ced170ff77663a5b2c40";
+      hash = "sha256-pT9ElNdyVy53BiRHy/d1zJNtSPG0mSJmBoFq/gRizMk=";
     };
     meta.homepage = "https://github.com/vimwiki/vimwiki/";
     meta.license = lib.licenses.unfree;
@@ -25100,12 +25100,12 @@ final: prev: {
 
   vissort-vim = buildVimPlugin {
     pname = "vissort.vim";
-    version = "0-unstable-2025-03-29";
+    version = "0-unstable-2026-04-28";
     src = fetchFromGitHub {
       owner = "navicore";
       repo = "vissort.vim";
-      rev = "2572491531f824f9761a607807091bd7ec78373b";
-      hash = "sha256-I/aM4syuxx6DznHqY561Ya51+i+s4ZRdpOMvnFL3qFk=";
+      rev = "d5ea31590e21d23894ce91847481a4f2310eef10";
+      hash = "sha256-CMlNoGIU3Coe5H3sqFMT/CXFa7Kz2IKQZkEQ5/D/zhE=";
     };
     meta.homepage = "https://github.com/navicore/vissort.vim/";
     meta.license = lib.licenses.unfree;
@@ -25576,12 +25576,12 @@ final: prev: {
 
   y9nika-nvim = buildVimPlugin {
     pname = "y9nika.nvim";
-    version = "0-unstable-2026-04-15";
+    version = "0-unstable-2026-04-29";
     src = fetchFromGitHub {
       owner = "y9san9";
       repo = "y9nika.nvim";
-      rev = "b6b0bfe1b00f27b1113672a570b184d725fecb7a";
-      hash = "sha256-oiYZ6qSHiYaBMDtLGUT9jWltFpm91aa2koVhS4mVDRs=";
+      rev = "8f04a16421c79564073e5e680192d0b493f79436";
+      hash = "sha256-ZGccQC4YVLlWECXsxUTPjsEIoKyE0kXjRpkXUmYAQ50=";
     };
     meta.homepage = "https://github.com/y9san9/y9nika.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
@@ -25661,12 +25661,12 @@ final: prev: {
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "13.1.5-unstable-2026-04-26";
+    version = "13.1.5-unstable-2026-04-30";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "21d84984103c82628a1f5818eca8c6dd3fd0cc8a";
-      hash = "sha256-3j48RTmA7TUV92zsEGo4caULgqVCcC/OKjqBS1MXEHk=";
+      rev = "b4427509b21e470810e28a7b5cb6dc7df418ba9b";
+      hash = "sha256-rzCmSlyOsRNKxsPxGvJFysY7M6+NhJNfkB5evhXCHhE=";
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
     meta.license = lib.meta.getLicenseFromSpdxId "MIT";
