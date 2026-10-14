From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] vimPlugins: update on 2026-10-13
Date: Wed, 14 Oct 2026 18:51:44 +0000
Message-ID: <574097.patch.dcf70698311c@nixpkgs.nixlore.dev>
In-Reply-To: <574097@nixpkgs.nixlore.dev>
References: <574097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574097/commits/dcf70698311cc16cece9e6f8f635ec64ec12385a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 200 +++++++++---------
 1 file changed, 100 insertions(+), 100 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 262bc4359909..16ee2be53fec 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-10-07";
+    version = "0-unstable-2026-10-12";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "31626d9d0a95418bf12a8b3f0e8f9f42e73e1f35";
-      hash = "sha256-KnXZT8OAHOBnRqWJ8xMnFh+Y4v+YqnAInu2+6hgMqyw=";
+      rev = "9ec57eeac6e2e14b7b9b9e74dc8b0ca4954a684b";
+      hash = "sha256-BBnr1dlLiaWNShjbAUF3I3EhusQ0fNbca7mstyrNhNI=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -1891,12 +1891,12 @@ final: prev: {
 
   blink-cmp-git = buildVimPlugin {
     pname = "blink-cmp-git";
-    version = "3.0.0-unstable-2026-05-28";
+    version = "3.0.0-unstable-2026-10-09";
     src = fetchFromGitHub {
       owner = "Kaiser-Yang";
       repo = "blink-cmp-git";
-      rev = "d3f2a9067ab028e779d08e61bf0b054939011316";
-      hash = "sha256-Q/QUN2R3zgrJwyypD3b7da1PVOnn8zyoqctoyhZdK+M=";
+      rev = "52fae6028287b5c2663f26e60a9db00ff647c4d3";
+      hash = "sha256-ieP00W8jLB7qgV1DiU2+zyr8IiEttMCVgh8EY9zPQIw=";
     };
     meta.homepage = "https://github.com/Kaiser-Yang/blink-cmp-git/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -2241,12 +2241,12 @@ final: prev: {
 
   bufferize-vim = buildVimPlugin {
     pname = "bufferize.vim";
-    version = "0.1.0-unstable-2023-02-25";
+    version = "0.1.0-unstable-2026-09-30";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "bufferize.vim";
-      rev = "ec7c4445a97f19e5784a6fb6ad3c3d4a8ff505ac";
-      hash = "sha256-JIykUDweq54RxKHNTS6QqZi2CTLPTig9nY30Gzgp08o=";
+      rev = "ead5b0075f919bfcbc98959471e00e41051255e8";
+      hash = "sha256-4Z1YnjJelpvIQytYKpz2Wr/9gpXSvWNeULMU4Lqr5mo=";
     };
     meta.homepage = "https://github.com/AndrewRadev/bufferize.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3443,12 +3443,12 @@ final: prev: {
 
   cobalt2-nvim = buildVimPlugin {
     pname = "cobalt2.nvim";
-    version = "0-unstable-2025-09-06";
+    version = "0-unstable-2025-10-02";
     src = fetchFromGitHub {
       owner = "lalitmee";
       repo = "cobalt2.nvim";
-      rev = "0cc17f3491feba19ed62b2d9622577f7822a0113";
-      hash = "sha256-YmNd6atWTwAlgZItgFXgaLinTbAMWpQE5Jc/rWNstRo=";
+      rev = "e48db69f3ea8df649f23a79f1a6b34548cda5301";
+      hash = "sha256-BrjCsRcASpkGnK7K9kjaklpqE2MU0b88Z+cjGzzXTU4=";
     };
     meta.homepage = "https://github.com/lalitmee/cobalt2.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4844,12 +4844,12 @@ final: prev: {
 
   demicolon-nvim = buildVimPlugin {
     pname = "demicolon.nvim";
-    version = "2.0-unstable-2026-10-07";
+    version = "2.0-unstable-2026-10-09";
     src = fetchFromGitHub {
       owner = "mawkler";
       repo = "demicolon.nvim";
-      rev = "abb72d7edeb48f3fc06f991dc67fd9efb354b957";
-      hash = "sha256-czt+MHopZ44/bxkyPmgPSB5S5eLF5VeQlolSrxlb9Pc=";
+      rev = "2ecc6486f1fd538ff3da48136df85ab0c776cc3b";
+      hash = "sha256-OodObSVUR9b5YBpZ9C9/a3VhuNYqC/1TpYnh6zIgYTQ=";
     };
     meta.homepage = "https://github.com/mawkler/demicolon.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5532,12 +5532,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-10-06";
+    version = "0-unstable-2026-10-10";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "a129069375445150b239387b12151a3dad5da1d2";
-      hash = "sha256-WAPjRLPEc6FEhcDZdMPyMw0F/nFFt75s+UQhUPK7iFo=";
+      rev = "19974e83b046aee8e722d27adad06e9f9ccf6499";
+      hash = "sha256-yAL3zFT2bDWdyc9v3ti681CpUm8NwUHDkYtHYKX0+4s=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6837,11 +6837,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-09-21";
+    version = "1.1.0-unstable-2026-10-09";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "185263ed2fc125b377f0825736b32702943bad43";
-      hash = "sha256-T4O2tCefTnA4gzIlIhK1RXAj/OFlYUWbdCJsVLdDODY=";
+      rev = "e36c687410733b9a8318b98bd01561f9482cf43b";
+      hash = "sha256-e0IRUo02QhEZOX9NMhsN7ixV7lMn9rhXduN0ORcmKBA=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -6933,12 +6933,12 @@ final: prev: {
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "0.11-unstable-2026-09-11";
+    version = "0.11-unstable-2026-10-11";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "f5d1f11d4f616efbe2339286310bb89c4853d769";
-      hash = "sha256-/8AcDSqrAZj8xxpbWWgHVDQgwYyYiO00+7VTXhR23os=";
+      rev = "eb08c23f0bb291905cac63d81cd68f6a994c81e6";
+      hash = "sha256-f6ukfkZu75BoJ125XaCfbkyFlIYBMQeX57lfl7LJTbA=";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -7551,12 +7551,12 @@ final: prev: {
 
   hex-nvim = buildVimPlugin {
     pname = "hex.nvim";
-    version = "0-unstable-2025-07-27";
+    version = "0-unstable-2026-10-11";
     src = fetchFromGitHub {
       owner = "RaafatTurki";
       repo = "hex.nvim";
-      rev = "b46e63356a69e8d6f046c38a9708d55d17f15038";
-      hash = "sha256-Zhn1o2QNCDy9YREBY+12P0VlDLLFw9sE080xVkYVKGg=";
+      rev = "4992bced282c4cd9d3ac7a7522a1baabbfe62a2a";
+      hash = "sha256-w8LUgwrN7nRmcwqqK9LMgwSi5+QaS/sKdgks3x638B8=";
     };
     meta.homepage = "https://github.com/RaafatTurki/hex.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8181,12 +8181,12 @@ final: prev: {
 
   iron-nvim = buildVimPlugin {
     pname = "iron.nvim";
-    version = "0-unstable-2026-09-15";
+    version = "0-unstable-2026-10-09";
     src = fetchFromGitHub {
       owner = "Vigemus";
       repo = "iron.nvim";
-      rev = "0168b419bc7df70cd2d97c2ec8158b6b002450b2";
-      hash = "sha256-2oQ4CGcdxVJpubxv+NQLbVk3cW38iP45xX3rAL1ZOl4=";
+      rev = "5e73b979e83b959b0965cf75ec8ee324afaf3d34";
+      hash = "sha256-QLFQe/nU7E8A2O3K1iyS83+Ow8JLxud0sC/eOBx9iQ8=";
     };
     meta.homepage = "https://github.com/Vigemus/iron.nvim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -8279,12 +8279,12 @@ final: prev: {
 
   jedi-vim = buildVimPlugin {
     pname = "jedi-vim";
-    version = "0.11.2-unstable-2026-06-16";
+    version = "0.11.2-unstable-2026-10-13";
     src = fetchFromGitHub {
       owner = "davidhalter";
       repo = "jedi-vim";
-      rev = "a13c7bf64dbb4abcf676b4e41c5fedc2d4e7f6dd";
-      hash = "sha256-Fy0zJHambtY9T4KPWXBc7wXktXo/EIUr6t+eehFAz3M=";
+      rev = "4742387e33b2378c47da6661b9a57104c1c778c4";
+      hash = "sha256-8NoLeVpeZJmJM2W/uk/HBubU3AneQp1RiLdNDPMzLaY=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/davidhalter/jedi-vim/";
@@ -9035,12 +9035,12 @@ final: prev: {
 
   lightline-lsp = buildVimPlugin {
     pname = "lightline-lsp";
-    version = "0-unstable-2026-04-25";
+    version = "0-unstable-2026-10-10";
     src = fetchFromGitHub {
       owner = "spywhere";
       repo = "lightline-lsp";
-      rev = "5c00998b7fe06c101d887479ea9b753100527037";
-      hash = "sha256-XOL0sphbhXoViIOAiOnvfsA0GMB8zx5pY0xIkQ2y8p8=";
+      rev = "aef034311ded5710259768e82b1e0c42c9144653";
+      hash = "sha256-OZa7cQSJGq1v60LQDf8p7PzNIgsB6vzEidALKtcHJTw=";
     };
     meta.homepage = "https://github.com/spywhere/lightline-lsp/";
     meta.license = unfree;
@@ -9105,12 +9105,12 @@ final: prev: {
 
   linediff-vim = buildVimPlugin {
     pname = "linediff.vim";
-    version = "0.3.0-unstable-2026-04-17";
+    version = "0.3.0-unstable-2026-09-30";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "linediff.vim";
-      rev = "c3780609769a93f4f59421b6324355f37e0ee6c5";
-      hash = "sha256-27Lu2U+/XELoT7yV4r0wqsFW/w8Z1BA4UDQslq1dOg4=";
+      rev = "5ed585de3af720f86e895590ad30694145879e2b";
+      hash = "sha256-XnYhIEkufFkJiq82Xi6VCUX+a43HgM8NQKlgKOc/SCE=";
     };
     meta.homepage = "https://github.com/AndrewRadev/linediff.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11275,12 +11275,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-10-06";
+    version = "1.4.0-unstable-2026-10-13";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "75937745a588627bb4c05872574bc42cfd438048";
-      hash = "sha256-Nhh/wNEdB50LRqjITDjPQN8BBtGEjjcNsHZC36UVB2g=";
+      rev = "f64f69999d545e5474ce71401140053e4d47d94f";
+      hash = "sha256-EMQWZOAF84kqhL/wn4EYA46mU2XSvosGKjKAHXRDVsY=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11359,12 +11359,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-09-30";
+    version = "3.0.0-unstable-2026-10-13";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "70708be9664b7fcdd010eb07bdc3ebc9311c2027";
-      hash = "sha256-GRsi6WHNa87RsOD/S+wCYFr4TOqNql/ivT5a/vyRqf8=";
+      rev = "fb6a56256174e28d8bb1c05a3172712d5c7b0ec5";
+      hash = "sha256-KZYhfu1aTRs3k0bFhMDoLtxjeIo3mRilcDiCF4KtDbY=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11639,12 +11639,12 @@ final: prev: {
 
   neotest-dotnet = buildVimPlugin {
     pname = "neotest-dotnet";
-    version = "1.7.0-unstable-2025-09-08";
+    version = "1.7.0-unstable-2026-10-12";
     src = fetchFromGitHub {
       owner = "Issafalcon";
       repo = "neotest-dotnet";
-      rev = "e27c67a856ce67cc968b773d01a35ec07459bb8b";
-      hash = "sha256-q241RKlgzgrUHxGJvGZC+voCIeTqGzdXu8KkZBCd6bo=";
+      rev = "16e90478a11089d62171b5384f1ecd07416ce2cc";
+      hash = "sha256-5vUqdaRuQ2dQauEsIY4XS9Dx3x7zDB8lTz0Xnbu1mZg=";
     };
     meta.homepage = "https://github.com/Issafalcon/neotest-dotnet/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12173,12 +12173,12 @@ final: prev: {
 
   nfnl = buildVimPlugin {
     pname = "nfnl";
-    version = "1.4.0-unstable-2026-09-25";
+    version = "1.4.0-unstable-2026-10-09";
     src = fetchFromGitHub {
       owner = "Olical";
       repo = "nfnl";
-      rev = "abf41f588ee6e3612816ec70402a4b182ddbbd51";
-      hash = "sha256-kx2Gto4x5fvEEhJ/oRcyJxDzePyAe4mH0zGXu0Qbd6M=";
+      rev = "7a4ba217167fee57e9bf175405636ced49aa9f83";
+      hash = "sha256-WXPBJUF6cJrfkVybk/O1TJDNtIrG3QL/Yo3jCVY4XAI=";
     };
     meta.homepage = "https://github.com/Olical/nfnl/";
     meta.license = getLicenseFromSpdxId "Unlicense";
@@ -12606,12 +12606,12 @@ final: prev: {
 
   nvim-autopairs = buildVimPlugin {
     pname = "nvim-autopairs";
-    version = "0.10.0-unstable-2026-08-23";
+    version = "0.10.0-unstable-2026-10-10";
     src = fetchFromGitHub {
       owner = "windwp";
       repo = "nvim-autopairs";
-      rev = "430522f95fe4fb7c511ec64f8c1a90cc6a66c05c";
-      hash = "sha256-WSSuk2lmBefKTseLDa/AwBUPEsjYsG41SYepPZw/rpM=";
+      rev = "3172f40c16563db871a58f20d205c710ad782311";
+      hash = "sha256-IcVPwyy5rEyuTydWicXVMdhDPyX5dNohN767dmPOzug=";
     };
     meta.homepage = "https://github.com/windwp/nvim-autopairs/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14042,12 +14042,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-10-03";
+    version = "0.10.0-unstable-2026-10-10";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "e289100ff98969e118c702199d88b764ce9e7fdf";
-      hash = "sha256-SzY06VxjUr6uG6f1Brn4qsb3t7hZMd3JAzl0D15Xcxk=";
+      rev = "1a4f47b03dfe92d28de7d5654c67327ef008c9e6";
+      hash = "sha256-lqltLeAEVJLXOhmhcKEDPTZYWYcjOHWaILZyMM3rZx4=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14056,12 +14056,12 @@ final: prev: {
 
   nvim-treesitter-context = buildVimPlugin {
     pname = "nvim-treesitter-context";
-    version = "1.0.0-unstable-2026-08-02";
+    version = "1.0.0-unstable-2026-10-09";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-context";
-      rev = "f3061339b8eaf9fda873600bc425b8d2d8502533";
-      hash = "sha256-1aCV2J243C28+hiTMacVcLfEfVRYfpnLBQgCoOX24gM=";
+      rev = "8decd73460d26ef0a0befb745d022dd1fc2c38b8";
+      hash = "sha256-TQmvxQXqFlENw+xHOcIbf0FK/J1ZTPJEplU/fHatdWA=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-context/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14504,12 +14504,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "0-unstable-2026-08-28";
+    version = "0-unstable-2026-10-09";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "af2411604b51cb4a0f3e2de50b1b7cacc2581c48";
-      hash = "sha256-+99/ZSM+t+sQMLo1STpgoGsPZcR2SXnUOxYQ093cMYw=";
+      rev = "4da45270d8d50df74719b1886270419337ee7005";
+      hash = "sha256-0QlHlo7EoXkcUunqtcurusOS3x/PSxp0gGrTOdFtiGo=";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14854,12 +14854,12 @@ final: prev: {
 
   outline-nvim = buildVimPlugin {
     pname = "outline.nvim";
-    version = "1.2.0-unstable-2026-10-07";
+    version = "1.2.0-unstable-2026-10-10";
     src = fetchFromGitHub {
       owner = "hedyhli";
       repo = "outline.nvim";
-      rev = "b8016e8d41dd34f45ce16efdb8f27c8f4ff8bc8e";
-      hash = "sha256-MnJQWmg5/hSIR8le+mrgmAAT7l4UKpZP4Ca6s78Jr0g=";
+      rev = "d8e48fe265fa9c33364809bf9cf32a1f032a8ac1";
+      hash = "sha256-BKK5VR9QV53DD47zRNZCUQLJvWguVp3KszpDzYowfEU=";
     };
     meta.homepage = "https://github.com/hedyhli/outline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15205,12 +15205,12 @@ final: prev: {
 
   pi-nvim = buildVimPlugin {
     pname = "pi.nvim";
-    version = "0-unstable-2026-09-03";
+    version = "0-unstable-2026-10-12";
     src = fetchFromGitHub {
       owner = "pablopunk";
       repo = "pi.nvim";
-      rev = "fab2a7932a5478e522d609a9fd39a7aac6c0440d";
-      hash = "sha256-biRULkVUP8M04GaBNXwPSxOB4EUDOPoaBaYHeEQR36o=";
+      rev = "0ef8a23f4705cb62c299a27b79942ca2c7fba59f";
+      hash = "sha256-sn9MXxkuMmWOFkOPFlY0Ci23L5FUR/1VyIrE+87UaX8=";
     };
     meta.homepage = "https://github.com/pablopunk/pi.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16256,15 +16256,15 @@ final: prev: {
 
   scope-nvim = buildVimPlugin {
     pname = "scope.nvim";
-    version = "0-unstable-2025-10-15";
+    version = "0-unstable-2026-10-12";
     src = fetchFromGitHub {
       owner = "tiagovla";
       repo = "scope.nvim";
-      rev = "228aabdb1b9cc74f0c0ccec88e79873857236e49";
-      hash = "sha256-HsXeGF1eSZ4wjvkzeIGmjBr0/tv3QIXT7cvbW8p+ESI=";
+      rev = "01cc3d5bb794e6d7afbb1b02a7e941ddf736d9ea";
+      hash = "sha256-G1pwncIeE4nvZmGBzNkDmy9ZrBma7MCMD+vFc+ua2O4=";
     };
     meta.homepage = "https://github.com/tiagovla/scope.nvim/";
-    meta.license = unfree;
+    meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
 
@@ -16466,12 +16466,12 @@ final: prev: {
 
   sideways-vim = buildVimPlugin {
     pname = "sideways.vim";
-    version = "0.4.0-unstable-2025-07-28";
+    version = "0.4.0-unstable-2026-10-08";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "sideways.vim";
-      rev = "1efb7db049e5536742dc89205f6e229297c31230";
-      hash = "sha256-ppAkCANt9qOh4BlXErIuIXOTne5OKYmmPggSRNKnx6M=";
+      rev = "631e8f4e5260960592b7672990e806b1b280d4b3";
+      hash = "sha256-nvWDNQIj/25tm4kCxyyp95gk5tsfacSGebwQzAPSqAw=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/AndrewRadev/sideways.vim/";
@@ -17251,12 +17251,12 @@ final: prev: {
 
   switch-vim = buildVimPlugin {
     pname = "switch.vim";
-    version = "0.3.0-unstable-2026-02-25";
+    version = "0.3.0-unstable-2026-09-30";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "switch.vim";
-      rev = "297346b630943ebd4ea58598dfd30bae5debc739";
-      hash = "sha256-mLG3A6ydwoHVlCKUeBAxU5qp8AeW57IX0jf/0WUk+I4=";
+      rev = "a824d660dc97db9798be1b7103b1114b6c3da13d";
+      hash = "sha256-buxCxNfvCA1NVfnZQNTp0COVdJsqGeiYHu9yafC55/E=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/AndrewRadev/switch.vim/";
@@ -17420,12 +17420,12 @@ final: prev: {
 
   tagalong-vim = buildVimPlugin {
     pname = "tagalong.vim";
-    version = "0.2.2-unstable-2026-04-17";
+    version = "0.2.2-unstable-2026-09-30";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "tagalong.vim";
-      rev = "4710bd92f3fa7fedb60b28d01de1e69200e33a7a";
-      hash = "sha256-FiIJL6L3rYmCbvlNQnKnry0443mDzgTI9RxHjR5o2d0=";
+      rev = "979d2f3b204ca594af8a7c644c45a3eda84dccd4";
+      hash = "sha256-3I402BT/jtfyR3WS/gX+cDQTNqBmCcy/0hMvVUdibLA=";
     };
     meta.homepage = "https://github.com/AndrewRadev/tagalong.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18333,12 +18333,12 @@ final: prev: {
 
   tiny-inline-diagnostic-nvim = buildVimPlugin {
     pname = "tiny-inline-diagnostic.nvim";
-    version = "0-unstable-2026-07-05";
+    version = "0-unstable-2026-10-08";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-inline-diagnostic.nvim";
-      rev = "6264451f14119d63a52580e5198d6baf8518b0b2";
-      hash = "sha256-dG4eCcIRaHOPj75DNOBJAqo2Vy7LAQ0QfWOVD94FloA=";
+      rev = "46ae9b3c8f3039e96ff4497d190ad0aee091f30d";
+      hash = "sha256-SRverbbR2b7hhMDa0KCfumNcHP/ZAH/KgQ1KyNSS2EM=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-inline-diagnostic.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18545,12 +18545,12 @@ final: prev: {
 
   transparent-nvim = buildVimPlugin {
     pname = "transparent.nvim";
-    version = "0-unstable-2026-06-12";
+    version = "0-unstable-2026-10-11";
     src = fetchFromGitHub {
       owner = "xiyaowong";
       repo = "transparent.nvim";
-      rev = "e00ca1cf09caef575edf8da7e5a8b9193893b4c7";
-      hash = "sha256-VMWvh5QLV7y65SPEbKacrdL6WvHSF+z+LEaWugxqQOI=";
+      rev = "792b1d6caff49ba0c166921d78495273d25a7edd";
+      hash = "sha256-dKBzYRVMXSIos7ZLNIvcI486uZkWMi/Z+Xy3NA+CGWg=";
     };
     meta.homepage = "https://github.com/xiyaowong/transparent.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18559,12 +18559,12 @@ final: prev: {
 
   treesitter-modules-nvim = buildVimPlugin {
     pname = "treesitter-modules.nvim";
-    version = "0-unstable-2026-05-12";
+    version = "0-unstable-2026-10-10";
     src = fetchFromGitHub {
       owner = "MeanderingProgrammer";
       repo = "treesitter-modules.nvim";
-      rev = "290eec96bfc43ed28264661dd30e894a60c4b99c";
-      hash = "sha256-3pSVcSJDNIEt6JwCBmgzGDFk1DdPuhN5XQNi59L+YmQ=";
+      rev = "029af916ca137eee680bf58b5bb64f6e69ab6cca";
+      hash = "sha256-x4aQtayY+88xUyk8PiCzHf/RXoU5cMZ5uXhNVswuUvU=";
     };
     meta.homepage = "https://github.com/MeanderingProgrammer/treesitter-modules.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -20605,12 +20605,12 @@ final: prev: {
 
   vim-dadbod-manager-ui = buildVimPlugin {
     pname = "vim-dadbod-manager-ui";
-    version = "0-unstable-2026-10-11";
+    version = "0-unstable-2026-10-13";
     src = fetchFromGitHub {
       owner = "sergioia-dev";
       repo = "vim-dadbod-manager-ui";
-      rev = "3aba12f946f72e3d0797a26786851c9759260657";
-      hash = "sha256-pqLM7r4q7QYrc+OkOAH2gGPN3AJheabscYsbddqSe5g=";
+      rev = "ab5ea7b71cec9a753b90a0f8e8b2c9267b8c83bf";
+      hash = "sha256-9x3RkiL9rLhJ1dhLlNdnGd9BqXY3mZGjEzqWWr89R0Q=";
     };
     meta.homepage = "https://github.com/sergioia-dev/vim-dadbod-manager-ui/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -23365,12 +23365,12 @@ final: prev: {
 
   vim-paper = buildVimPlugin {
     pname = "vim-paper";
-    version = "0-unstable-2025-02-15";
+    version = "0-unstable-2026-10-09";
     src = fetchFromGitHub {
       owner = "yorickpeterse";
       repo = "vim-paper";
-      rev = "d8decc44569aec6247bae54d971e658bb8108399";
-      hash = "sha256-aQrjEvkme43uDT5z+c6iKYVVoH6m0wGemB+14nCeRzQ=";
+      rev = "1a998b3818f15c8848ea3fcf07b4c4351d977ef7";
+      hash = "sha256-0yYG/sY180rejGVd0zWN3poRf5WR88GEf09vZx4FQwM=";
     };
     meta.homepage = "https://github.com/yorickpeterse/vim-paper/";
     meta.license = getLicenseFromSpdxId "MPL-2.0";
@@ -25884,12 +25884,12 @@ final: prev: {
 
   whatif-vim = buildVimPlugin {
     pname = "whatif.vim";
-    version = "0-unstable-2022-06-19";
+    version = "0-unstable-2026-09-30";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "whatif.vim";
-      rev = "3c675fc637837a17a3243f851ce03442b20c2b42";
-      hash = "sha256-SEppeCRrj03pXoQotW1dCKDz35b067+zUwsZbSEGaj8=";
+      rev = "021d4bcf8ca2f6a3ace0cbcf74bb48e7a246a781";
+      hash = "sha256-OdP2uBIJn8uxujpeDO7k938zu7JGYiT8Qd3FBwbZm80=";
     };
     meta.homepage = "https://github.com/AndrewRadev/whatif.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
