From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins: update on 2026-01-16
Date: Fri, 16 Jan 2026 16:35:20 +0000
Message-ID: <480746.patch.fe16f5c46d05@nixpkgs.nixlore.dev>
In-Reply-To: <480746@nixpkgs.nixlore.dev>
References: <480746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480746/commits/fe16f5c46d05a5f7694bb834ce0e26a930f76505
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/generated.nix         | 479 +++++++++---------
 1 file changed, 238 insertions(+), 241 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ae9cad30b8d7..1128bde1203c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2,9 +2,8 @@
 {
   lib,
   buildVimPlugin,
-  buildNeovimPlugin,
   fetchFromGitHub,
-  fetchFromGitea,
+  fetchgit,
 }:
 
 final: prev: {
@@ -36,12 +35,12 @@ final: prev: {
 
   ChatGPT-nvim = buildVimPlugin {
     pname = "ChatGPT.nvim";
-    version = "0.1.1-alpha-unstable-2025-12-30";
+    version = "0.1.1-alpha-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "jackMort";
       repo = "ChatGPT.nvim";
-      rev = "fc5677069a62f2df5826d8fc396810a856f2334e";
-      hash = "sha256-XIV/3IkyiMb/b/4ocmXR1tWMZrUr653+R+lG0yebjXE=";
+      rev = "5c54a7e9de67e2f8f8c3ed60f872f4a34a3e65ff";
+      hash = "sha256-WpKyT/PePb9PQaIUghtNYd6FUoIB/ArcG9TduXhiBAc=";
     };
     meta.homepage = "https://github.com/jackMort/ChatGPT.nvim/";
     meta.hydraPlatforms = [ ];
@@ -166,12 +165,12 @@ final: prev: {
 
   Ionide-vim = buildVimPlugin {
     pname = "Ionide-vim";
-    version = "0-unstable-2025-12-23";
+    version = "0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "ionide";
       repo = "Ionide-vim";
-      rev = "c0b54bb9f14f7369769a1a7597c3b0d72f8af792";
-      hash = "sha256-mIgsxuKbqETKg4tuMZkeM2MYcIz9UT/ncWBGdjucz5M=";
+      rev = "99fc1f5878631bad3598ea90dab91419623be066";
+      hash = "sha256-pXeLjC+7VKKIOJIsIUu3HwpgJSyXayDAQX/eIaVmMAo=";
     };
     meta.homepage = "https://github.com/ionide/Ionide-vim/";
     meta.hydraPlatforms = [ ];
@@ -218,12 +217,12 @@ final: prev: {
 
   LeaderF = buildVimPlugin {
     pname = "LeaderF";
-    version = "1.25-unstable-2026-01-10";
+    version = "1.25-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "Yggdroot";
       repo = "LeaderF";
-      rev = "4bfe890bc319b2bd5be593767e237551858a479e";
-      hash = "sha256-Gja9WujBW3rdU0wpiKXt9+BKdKmvkyMHp9NZy94NsgA=";
+      rev = "0c519b83d4d880ed738479500e2c1039f28bf5be";
+      hash = "sha256-NFzJw2vduAb9oqyoyXJcjBNV8jUBMYywVYknItZYCGw=";
     };
     meta.homepage = "https://github.com/Yggdroot/LeaderF/";
     meta.hydraPlatforms = [ ];
@@ -413,12 +412,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-01-09";
+    version = "0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "f35b7747d4d536fba96aa098a4144e5c85252828";
-      hash = "sha256-Ys2LKIfJcWz99WxD1om+mttshdYQVm691US+/7bvW9U=";
+      rev = "fb7b9034285a5658c746faa12eff8c1c9d9b11b1";
+      hash = "sha256-YqpMq96FPe6WfzlYNXIC5UMpHdYmD90snYyiq59spms=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1169,12 +1168,12 @@ final: prev: {
 
   augment-vim = buildVimPlugin {
     pname = "augment.vim";
-    version = "0.45.0-unstable-2026-01-05";
+    version = "0.46.0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "augmentcode";
       repo = "augment.vim";
-      rev = "8ab5a6ed40b724f6c2a7937b76e9286a9aba2c08";
-      hash = "sha256-DsZB8pMssWia6scJaCng6+Tpj31lHhW0K81Jb5TbF+E=";
+      rev = "c3219039c350f8cb08ba0764c4d94674ff71a3e0";
+      hash = "sha256-6BKH0HpTE+/w8S6v8U8TWhprQ93Vi+ctKDAHFiMRLdE=";
     };
     meta.homepage = "https://github.com/augmentcode/augment.vim/";
     meta.hydraPlatforms = [ ];
@@ -1456,12 +1455,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "0-unstable-2026-01-09";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "5378f802fc52c56f467560dbc3ea626ad06aaa79";
-      hash = "sha256-dbj3IuvuxMkzaxZxXoiWAeHXyBSuSq2pdfACKajcpFo=";
+      rev = "5f140bdbb07c0767f0785c71407330c8c96e9bcf";
+      hash = "sha256-bUHc/L+J8G9PVkTWANBz207ThXMW24F9nNNCAb+eXgM=";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.hydraPlatforms = [ ];
@@ -1482,12 +1481,12 @@ final: prev: {
 
   base46 = buildVimPlugin {
     pname = "base46";
-    version = "0-unstable-2025-11-07";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "base46";
-      rev = "45b336ec52615dd1a3aa47848d894616dd6293a5";
-      hash = "sha256-vhXeujpDxQFWLTXBAILFPw+JoEc12uS8MNX1+K0MxpA=";
+      rev = "884b990dcdbe07520a0892da6ba3e8d202b46337";
+      hash = "sha256-AUdBZbGcPDtixHMFms9Y0EyUdAXOzvcA2AbrRdYQ4ig=";
     };
     meta.homepage = "https://github.com/nvchad/base46/";
     meta.hydraPlatforms = [ ];
@@ -1820,12 +1819,12 @@ final: prev: {
 
   blink-ripgrep-nvim = buildVimPlugin {
     pname = "blink-ripgrep.nvim";
-    version = "2.2.2-unstable-2026-01-09";
+    version = "2.2.2-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "blink-ripgrep.nvim";
-      rev = "77eedf73894688d1cccc13dc12df41afd276ca6b";
-      hash = "sha256-484EXIn0az9FoMW2CTtjMK4Sh9iXtLDu+ZGexvfL0Ks=";
+      rev = "90b8ea49600dc0008cd874797a7f2f6a2a5806e3";
+      hash = "sha256-CsUSNBS+S9A6YpE/kUCAyFGBcQ9/QgqmIANLSzzCP/U=";
     };
     meta.homepage = "https://github.com/mikavilpas/blink-ripgrep.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3198,12 +3197,12 @@ final: prev: {
 
   codecompanion-nvim = buildVimPlugin {
     pname = "codecompanion.nvim";
-    version = "18.3.2-unstable-2026-01-10";
+    version = "18.4.1-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "codecompanion.nvim";
-      rev = "85f6b7799f18392fc83ac985ff9c8da42894fd5c";
-      hash = "sha256-cZcUGTVZJ+eGBzteP2djKEHTydFdOQ1CcrAUQ7vcz9M=";
+      rev = "c609f04870d32bf59720ea8e62315235a57de697";
+      hash = "sha256-f3Fin46KtArc5XxA2whagloFxPev/bThCTK+52fzQoM=";
     };
     meta.homepage = "https://github.com/olimorris/codecompanion.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3224,12 +3223,12 @@ final: prev: {
 
   codesettings-nvim = buildVimPlugin {
     pname = "codesettings.nvim";
-    version = "1.5.5-unstable-2026-01-10";
+    version = "1.5.5-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "mrjones2014";
       repo = "codesettings.nvim";
-      rev = "c3d9c0ad1a6a0091c40092fdc96257179587ad4e";
-      hash = "sha256-oBkz3XZyGsOaqUGv/pSfObq8qLWiKqZAwUpCQjVliL4=";
+      rev = "5d506dc7e965a6a62318abb12ea470340dd58726";
+      hash = "sha256-IvKjS/3j0Qrg65v++yWUQQSMK/c8gar9ZmOtbxYEoRc=";
     };
     meta.homepage = "https://github.com/mrjones2014/codesettings.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3523,12 +3522,12 @@ final: prev: {
 
   conform-nvim = buildVimPlugin {
     pname = "conform.nvim";
-    version = "9.1.0-unstable-2026-01-01";
+    version = "9.1.0-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "conform.nvim";
-      rev = "8314f4c9e205e7f30b62147069729f9a1227d8bf";
-      hash = "sha256-k8QZxMShy/lZnnhfvVSiSUi+P4HYikcO2EZHx13Tqp8=";
+      rev = "238f542a118984a88124fc915d5b981680418707";
+      hash = "sha256-zCPK7Q1v80Kc0xGoCLM5K3hLdKehF4GQiEfMtLbf39g=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/conform.nvim/";
@@ -3628,12 +3627,12 @@ final: prev: {
 
   copilot-lua = buildVimPlugin {
     pname = "copilot.lua";
-    version = "0-unstable-2026-01-10";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "zbirenbaum";
       repo = "copilot.lua";
-      rev = "5ace9ecd0db9a7a6c14064e4ce4ede5b800325f3";
-      hash = "sha256-Fh2kMKX/E4VZjxLp7im4ZmiuOgFAjqAtrfAmyh5zyfE=";
+      rev = "0ab400d547814b04b39a069208ff7b40ab22dfb5";
+      hash = "sha256-MsRC4M0GduXJ9JdGsgWxJGi7BHQMA3xOp1PV0Vd2ZUo=";
     };
     meta.homepage = "https://github.com/zbirenbaum/copilot.lua/";
     meta.hydraPlatforms = [ ];
@@ -3797,12 +3796,12 @@ final: prev: {
 
   csharpls-extended-lsp-nvim = buildVimPlugin {
     pname = "csharpls-extended-lsp.nvim";
-    version = "0.3.0-unstable-2025-12-31";
+    version = "0.3.0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "Decodetalkers";
       repo = "csharpls-extended-lsp.nvim";
-      rev = "e77786ebe8bd302731396e63e6fe1ef7c7f36e06";
-      hash = "sha256-onfCmAgKNQ5iM2XKbhmuxTAiPSau7SfQZ7jwMUyGtzs=";
+      rev = "bb33582d75bc3c45b1abe47712f3b96e969a6fe6";
+      hash = "sha256-Ixg7YWmqQAMFbUx1Z+CAOnF0lLwtiuXIgtGFxGNkPf4=";
     };
     meta.homepage = "https://github.com/Decodetalkers/csharpls-extended-lsp.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3927,12 +3926,12 @@ final: prev: {
 
   cyberdream-nvim = buildVimPlugin {
     pname = "cyberdream.nvim";
-    version = "5.3.0-unstable-2026-01-08";
+    version = "5.3.0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "scottmckendry";
       repo = "cyberdream.nvim";
-      rev = "7464438b099c0ebcd42c4b6dd9abbd6ed93cb7f8";
-      hash = "sha256-iU4HgEzjcZ/UE+aapTGWRcilaLmUy/QQnuIaTFT63Zg=";
+      rev = "2f8b572bbd69c3c93e6bb1f2b655f72b98b33ab7";
+      hash = "sha256-EJ6D9IS5ZwOgC44Nr+gQCK+audxBPEpGVOWhIGSe0Tc=";
     };
     meta.homepage = "https://github.com/scottmckendry/cyberdream.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4826,12 +4825,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-01-09";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "29441d4c4f5e2e8337e8810b09e55763c5aa803d";
-      hash = "sha256-5c7jWEQlq6EMM75Sbqt2q7djzZp4H4JZrdSl+oiEP8E=";
+      rev = "b1fb4be467880d6b3fd04a70c75bda9a78edfcb7";
+      hash = "sha256-HzLm8HSZOnU+PBBbIjpqW29VnbnR5ORYcBwNhnLoV2M=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4852,12 +4851,12 @@ final: prev: {
 
   ecolog-nvim = buildVimPlugin {
     pname = "ecolog.nvim";
-    version = "0.9.0-unstable-2025-12-10";
+    version = "0.9.0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "ph1losof";
       repo = "ecolog.nvim";
-      rev = "0053fb4f597d4f734b0ce0f84edc2e7a288bfc57";
-      hash = "sha256-6OPJHRMSLxPXDrPXx0xPP08CL+edDMYayk3bkNXLs/M=";
+      rev = "5e2f01e217b68be5d309382595c608295ad5460c";
+      hash = "sha256-j31yxzpz9DZP+Cx8JiTMnRmfZdWi7aOsQ53702rh1Jc=";
     };
     meta.homepage = "https://github.com/ph1losof/ecolog.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4931,12 +4930,12 @@ final: prev: {
 
   efmls-configs-nvim = buildVimPlugin {
     pname = "efmls-configs-nvim";
-    version = "1.10.1-unstable-2025-12-02";
+    version = "1.11.0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "creativenull";
       repo = "efmls-configs-nvim";
-      rev = "b175e35c5ea133e5bee42d90f91ce8419b4436a3";
-      hash = "sha256-X4sRGg8F91PvtpsqtX/RQ9UOcj8sC0/IpP4zwXnn0Sw=";
+      rev = "2dd907fe0043b95a901a9aee814f17804aa4426d";
+      hash = "sha256-YbGSb6G+CzeK8OFg/WXI1kLukmQHYG+wXxHNAqPDNfA=";
     };
     meta.homepage = "https://github.com/creativenull/efmls-configs-nvim/";
     meta.hydraPlatforms = [ ];
@@ -5414,12 +5413,12 @@ final: prev: {
 
   flutter-tools-nvim = buildVimPlugin {
     pname = "flutter-tools.nvim";
-    version = "2.1.0-unstable-2026-01-08";
+    version = "2.2.0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "nvim-flutter";
       repo = "flutter-tools.nvim";
-      rev = "e45f4ea45ac03f5f85b0205f9183bbd1ef4ddebb";
-      hash = "sha256-V8+3eb/F+9UvNK59M+CGKTZKk7aRppuGB4h+5mGelLw=";
+      rev = "677cc07c16e8b89999108d2ebeefcfc5f539b73c";
+      hash = "sha256-deLOga7lpWbhjDuww0HhKWCvtPA17dgFtF5ZoYCDvLw=";
     };
     meta.homepage = "https://github.com/nvim-flutter/flutter-tools.nvim/";
     meta.hydraPlatforms = [ ];
@@ -6182,12 +6181,12 @@ final: prev: {
 
   gruvbox-nvim = buildVimPlugin {
     pname = "gruvbox.nvim";
-    version = "2.0.0-unstable-2025-09-04";
+    version = "2.0.0-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "ellisonleao";
       repo = "gruvbox.nvim";
-      rev = "5e0a460d8e0f7f669c158dedd5f9ae2bcac31437";
-      hash = "sha256-EJG0MQ5fEh2lUxUnJhcBGJdV1l7AmKjUjwNdGAFIpnQ=";
+      rev = "a472496e1a4465a2dd574389dcf6cdb29af9bf1b";
+      hash = "sha256-dotM6G4JG1dC9/JwHDR+lg4bMv7zPVI9MgEqCgCGECQ=";
     };
     meta.homepage = "https://github.com/ellisonleao/gruvbox.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7134,12 +7133,12 @@ final: prev: {
 
   jj-nvim = buildVimPlugin {
     pname = "jj.nvim";
-    version = "0.3.0-unstable-2026-01-09";
+    version = "0.3.0-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "NicolasGB";
       repo = "jj.nvim";
-      rev = "80d3a88f160f36c0cfce7ba6e5ca48f801d89e7d";
-      hash = "sha256-nR1WxQ6OhlWQTmzCGtm/d2zzIQMYQaUPcu5mz3y1NTI=";
+      rev = "d13a5c9aec08318323f19fcdc1a1d2c469e00739";
+      hash = "sha256-8POSGuNYdAR2peyzN92vWR87GqWf+Y6I1arOwNxwd6U=";
     };
     meta.homepage = "https://github.com/NicolasGB/jj.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7186,12 +7185,12 @@ final: prev: {
 
   julia-vim = buildVimPlugin {
     pname = "julia-vim";
-    version = "1.0-unstable-2025-11-24";
+    version = "1.0-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "JuliaEditorSupport";
       repo = "julia-vim";
-      rev = "50efcc1c54079ed7f596fab0daeac354c252670e";
-      hash = "sha256-/V5/c5yT3cvnQm3EYVaPCYSzKMv0jJf6zjY0yVfYF2E=";
+      rev = "edd3512748bd07252fa79f3c01b759921192a319";
+      hash = "sha256-MMNfl2qEy8A0/5rdf1PSfExkRn2fzj8NcSgn5yAwVfU=";
     };
     meta.homepage = "https://github.com/JuliaEditorSupport/julia-vim/";
     meta.hydraPlatforms = [ ];
@@ -7512,12 +7511,12 @@ final: prev: {
 
   lean-nvim = buildVimPlugin {
     pname = "lean.nvim";
-    version = "2025.10.1-unstable-2025-12-29";
+    version = "2025.10.1-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "Julian";
       repo = "lean.nvim";
-      rev = "d799fb2060c175ac86d5c3f629bf34e96a68b1db";
-      hash = "sha256-qI7fNU3CyZmVxKYCHGDPrtLzBjqeeytkpJzVLScYFkU=";
+      rev = "41c695d6712be65250a27c4df241be31da434e22";
+      hash = "sha256-mtGP9ofHn+PJQwUKpiJguhfZWjm+j37Wfuk35m6TJi0=";
     };
     meta.homepage = "https://github.com/Julian/lean.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7915,12 +7914,12 @@ final: prev: {
 
   live-preview-nvim = buildVimPlugin {
     pname = "live-preview.nvim";
-    version = "0.9.5-unstable-2026-01-02";
+    version = "0.9.6-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "brianhuster";
       repo = "live-preview.nvim";
-      rev = "02cb7f56a1145724d711a78c26c0200106695c99";
-      hash = "sha256-UhYdAQ748qErGhFk94VIaykf4eu8QHeq7pHOrnLv660=";
+      rev = "5f517e80c1ca734a2bd6ace2115b36c51464f7e9";
+      hash = "sha256-dDpJn0Wr5f7gWZazrvzEUMa/MsDAogK77Dp6M8aMABI=";
     };
     meta.homepage = "https://github.com/brianhuster/live-preview.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7954,12 +7953,12 @@ final: prev: {
 
   llama-vim = buildVimPlugin {
     pname = "llama.vim";
-    version = "0-unstable-2025-12-27";
+    version = "0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "ggml-org";
       repo = "llama.vim";
-      rev = "8e7d1d0a1b00529fc4601b24e134d214e67c44f6";
-      hash = "sha256-/ENW9qWBdXaD/aXc+FhWsEe0bvWEmNl5Uv9szXCDjRs=";
+      rev = "699a0882e2990abf1024b2bff70f5e8152456fe5";
+      hash = "sha256-GGxhDoS8PMutm+QCKxfOQTCG7wyDlB5C2B9wAk/rcjg=";
     };
     meta.homepage = "https://github.com/ggml-org/llama.vim/";
     meta.hydraPlatforms = [ ];
@@ -8136,12 +8135,12 @@ final: prev: {
 
   lspkind-nvim = buildVimPlugin {
     pname = "lspkind.nvim";
-    version = "0-unstable-2025-09-18";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "onsails";
       repo = "lspkind.nvim";
-      rev = "3ddd1b4edefa425fda5a9f95a4f25578727c0bb3";
-      hash = "sha256-TVKYttrJrEgKfQaEsVGDQH/1i5vr0B3sJIJ4wtQWzns=";
+      rev = "53374a2dbcb959f1d0d5d3cf6c47c4b029151c6e";
+      hash = "sha256-I4mKAFk0qcaSfKOZHWiWHWRspP0pc9SpDI2Fk4LgBic=";
     };
     meta.homepage = "https://github.com/onsails/lspkind.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8370,12 +8369,12 @@ final: prev: {
 
   markview-nvim = buildVimPlugin {
     pname = "markview.nvim";
-    version = "28.0.0-unstable-2025-12-28";
+    version = "28.0.0-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "OXY2DEV";
       repo = "markview.nvim";
-      rev = "18fc148c83925919d94f3fc8e5c74f2d108b9b44";
-      hash = "sha256-b5cGAMlE9kn7JMo//60QH5Kh/rCm3pgWllAk413uKr8=";
+      rev = "900272b66043d5e3d3f5a74b34eb4e93d3a0ce88";
+      hash = "sha256-RDn4wfnAXD/u/78QE7R+vIgjK061R2dsWha+gMatYcY=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/OXY2DEV/markview.nvim/";
@@ -8384,12 +8383,12 @@ final: prev: {
 
   mason-lspconfig-nvim = buildVimPlugin {
     pname = "mason-lspconfig.nvim";
-    version = "2.1.0-unstable-2026-01-10";
+    version = "2.1.0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "mason-org";
       repo = "mason-lspconfig.nvim";
-      rev = "fe661093f4b05136437b531e7f959af2a2ae66c8";
-      hash = "sha256-mS+PMT5l+NfEQOFAOIXYXHO4ZZmVxR6gJIpd3g5l5fI=";
+      rev = "80c0130c5f16b551865a69e832f1feadeedb5fbe";
+      hash = "sha256-PXAzVZZ1HLous3CqoP+iV2Nld16PB6a3Eo9Sz649r6o=";
     };
     meta.homepage = "https://github.com/mason-org/mason-lspconfig.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8696,12 +8695,12 @@ final: prev: {
 
   mini-cmdline = buildVimPlugin {
     pname = "mini.cmdline";
-    version = "0.17.0-unstable-2026-01-02";
+    version = "0.17.0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.cmdline";
-      rev = "9b55f71f84b11627e80f6a060979695cb5c6e0c0";
-      hash = "sha256-WAQq0ItQ42cAzoMkiAYUNt1uRsuUpC7yvXjdTfh1pIo=";
+      rev = "8454b2c7d84ac774135dcf631f61c63c67d8d6c3";
+      hash = "sha256-qLH6pGz43ZJsvwst3ITJ1fwJtq6NwzE2tIukATLunN4=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.cmdline/";
     meta.hydraPlatforms = [ ];
@@ -8813,12 +8812,12 @@ final: prev: {
 
   mini-files = buildVimPlugin {
     pname = "mini.files";
-    version = "0.17.0-unstable-2025-12-12";
+    version = "0.17.0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.files";
-      rev = "22c64f010eef047ed270e29e7cc266cd4740787e";
-      hash = "sha256-FkjUtwjTkqE9sQRgh8ytISUkbf6EnSDCQ/m9wkWg3bY=";
+      rev = "fafacfecdd6c5a66bb10d173a749f3c098e84498";
+      hash = "sha256-ZxDbr6SSXkKInJ/NwYtknKpjFQSvjJLUFY0qDa3ctWM=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.files/";
     meta.hydraPlatforms = [ ];
@@ -8995,12 +8994,12 @@ final: prev: {
 
   mini-nvim = buildVimPlugin {
     pname = "mini.nvim";
-    version = "0.17.0-unstable-2026-01-10";
+    version = "0.17.0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.nvim";
-      rev = "8dccba88fc4dce006ca0ad668067c9e0d5ce7702";
-      hash = "sha256-5TtVFnngyu0oVsmSDz5ywov1rJdwh1oDodqr1zg2NXM=";
+      rev = "c9d3bc2df3015d82eabe3d2d88dac1ef5746e9e8";
+      hash = "sha256-WKsMLLWannZUywOpI/ZnlLCIAwNwr1UEGRLP31mDA54=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9034,12 +9033,12 @@ final: prev: {
 
   mini-pick = buildVimPlugin {
     pname = "mini.pick";
-    version = "0.17.0-unstable-2026-01-06";
+    version = "0.17.0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.pick";
-      rev = "aa242acc17683515d8f749552aebe061bced9132";
-      hash = "sha256-P297m6bhzmZBVNTf7dA61kCO650L5PK9h/b3pxErPu4=";
+      rev = "66148e0e4e2d087c86326c6b58d663da4dde8fc5";
+      hash = "sha256-t7+goJcRfwIO+MyZN7TvpzA4V61Fce5pyiMVRmi8Vvg=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.pick/";
     meta.hydraPlatforms = [ ];
@@ -9671,12 +9670,12 @@ final: prev: {
 
   neo-tree-nvim = buildVimPlugin {
     pname = "neo-tree.nvim";
-    version = "3.38.0-unstable-2026-01-10";
+    version = "3.38.0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "nvim-neo-tree";
       repo = "neo-tree.nvim";
-      rev = "8967c38933b8db71e8210185fc08fdab92fa5e6e";
-      hash = "sha256-aog8FBJmdpx+QoSjimwYEGhP8LxTti8qvcVghbTdbHs=";
+      rev = "93a867a28838d78700f6c382b46d82112134a220";
+      hash = "sha256-ADt6At+NMmgQ0+gyv/EZJAlS3aFlAM+MVqAzPZzkF3o=";
     };
     meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9697,12 +9696,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-01-09";
+    version = "1.4.0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "f063e7357b74162f0299e3a731fbb2e66fd79f6b";
-      hash = "sha256-g/3aveyBphhfH9zrThMj+06aDdcuuYH4k8myJRGGuJw=";
+      rev = "3115c11d7e7e1bc68f9f86cb72bbc45d5be5edb8";
+      hash = "sha256-nNMe1H00klP7PCJTfcAwqiP2a+SS8vXScSVbjP6MOw8=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10090,12 +10089,12 @@ final: prev: {
 
   neotest-haskell = buildVimPlugin {
     pname = "neotest-haskell";
-    version = "3.0.1-unstable-2026-01-04";
+    version = "3.0.1-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "MrcJkb";
       repo = "neotest-haskell";
-      rev = "0e1c3fa06c4c14fac89453f69fd23b683ccaebc5";
-      hash = "sha256-1pySpo7g6gxmislhfzRqdseatkTGaEHhnEuJ0nQ9b6k=";
+      rev = "416999190932b9e8e36fd604dbe45c5c007515b1";
+      hash = "sha256-xHS/C742pTfims4cR8BJxb8mDyzplIGs9TcVnV7fHLg=";
     };
     meta.homepage = "https://github.com/MrcJkb/neotest-haskell/";
     meta.hydraPlatforms = [ ];
@@ -10103,12 +10102,12 @@ final: prev: {
 
   neotest-java = buildVimPlugin {
     pname = "neotest-java";
-    version = "0.30.0-unstable-2026-01-10";
+    version = "0.32.2-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "rcasia";
       repo = "neotest-java";
-      rev = "d50b0538f1c3e52f1af47473a3e25e6abe52fe55";
-      hash = "sha256-ZvxQhWXGa8bdpbUb8DdoWKDJz+7ECrzgX69+B0C5Nc4=";
+      rev = "2644feeece115b8bd04d0c68c9bc82a0c3973bdd";
+      hash = "sha256-qf5iFT+xsCYJrMTgS8PHLm5JehSC6PTosZzEYoaeKxw=";
     };
     meta.homepage = "https://github.com/rcasia/neotest-java/";
     meta.hydraPlatforms = [ ];
@@ -10507,14 +10506,12 @@ final: prev: {
   nidhogg-nvim = buildVimPlugin {
     pname = "nidhogg.nvim";
     version = "0-unstable-2026-01-11";
-    src = fetchFromGitea {
-      domain = "codeberg.org";
-      owner = "koibtw";
-      repo = "nidhogg.nvim";
+    src = fetchgit {
+      url = "https://codeberg.org/koibtw/nidhogg.nvim";
       rev = "a8c72aa204f68d5bd79a2508fbbed7b0ad2290cf";
       hash = "sha256-x8CryNcg3u5uCncCMTgK7yzCvk5MiomjKpdjNEoCQu4=";
     };
-    meta.homepage = "https://codeberg.org/koibtw/nidhogg.nvim/";
+    meta.homepage = "https://codeberg.org/koibtw/nidhogg.nvim";
     meta.hydraPlatforms = [ ];
   };
 
@@ -10533,12 +10530,12 @@ final: prev: {
 
   nightfly = buildVimPlugin {
     pname = "nightfly";
-    version = "0-unstable-2026-01-10";
+    version = "0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "bluz71";
       repo = "vim-nightfly-colors";
-      rev = "24f2c71dcdbf1adf4656812a62247d101b7a4974";
-      hash = "sha256-Y62WbXATjTXBKDRaMPwldrUojoHo4a27PmznTh65+gE=";
+      rev = "42f6c21fbe90fcf96b9139f3b970cc6415b73382";
+      hash = "sha256-WeyUP07Yg4rtpoIPW0SZefHOPAPCWmhSefWo5kqJbIA=";
     };
     meta.homepage = "https://github.com/bluz71/vim-nightfly-colors/";
     meta.hydraPlatforms = [ ];
@@ -10598,12 +10595,12 @@ final: prev: {
 
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
-    version = "0-unstable-2026-01-03";
+    version = "0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "tamago324";
       repo = "nlsp-settings.nvim";
-      rev = "be75b4b87a5ac30ba20f6bc0b7287ec5e4b7ce98";
-      hash = "sha256-58BKci+9nIvE4qOuwbGufBqJq5IwuCBzK2KCzXZo85A=";
+      rev = "04db94d055c87ed8873c2b8224840de1eec843aa";
+      hash = "sha256-d/X78LXv4f+Wpiu532VwACapVf1XjRpCoIaHx4oB75Q=";
     };
     meta.homepage = "https://github.com/tamago324/nlsp-settings.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10637,12 +10634,12 @@ final: prev: {
 
   no-neck-pain-nvim = buildVimPlugin {
     pname = "no-neck-pain.nvim";
-    version = "2.5.3-unstable-2025-12-31";
+    version = "2.5.3-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "shortcuts";
       repo = "no-neck-pain.nvim";
-      rev = "e5d1abf50010a1fb4285493202467aa982b459c2";
-      hash = "sha256-Hyp+OWTgzsAIrrDRfrjPN+2MeKBW7xRGvRh8towJ2JM=";
+      rev = "4bc52782524fd50c5658685d584df6fa48fe49f9";
+      hash = "sha256-nyWYMl6W9ToAMtMJRiudH1FjsuI+5WPg27RO25gMX6s=";
     };
     meta.homepage = "https://github.com/shortcuts/no-neck-pain.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10676,12 +10673,12 @@ final: prev: {
 
   none-ls-nvim = buildVimPlugin {
     pname = "none-ls.nvim";
-    version = "0-unstable-2026-01-07";
+    version = "0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "none-ls.nvim";
-      rev = "1fcf9cbf9acf893455c6cee792537aa709de62cb";
-      hash = "sha256-jMUCgRJhwQJFmKcHwZaXHKMlDRkT2miX1MRkK4yjYQ8=";
+      rev = "3c206dfedf5f1385e9d29f85ffaec7874358592a";
+      hash = "sha256-WLRNPTttuB9M12hkpk5FVFmnvdwZpsBvIJnfSdhF0zw=";
     };
     meta.homepage = "https://github.com/nvimtools/none-ls.nvim/";
     meta.hydraPlatforms = [ ];
@@ -10793,12 +10790,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "0-unstable-2026-01-01";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "ebf58649bc5c759ee6c730c87d8d2d4dd4124c0d";
-      hash = "sha256-cClr40i5k/DLWxJLzLTcswiIehYpH9M/xtlhaiJROvU=";
+      rev = "194248a95195059fa0e27031e59558c54108cc4c";
+      hash = "sha256-eE2tqnfY7M62YCodzLEF7Xm+d5iQpEisjNSkpv1q3q8=";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.hydraPlatforms = [ ];
@@ -10884,12 +10881,12 @@ final: prev: {
 
   nvim-bqf = buildVimPlugin {
     pname = "nvim-bqf";
-    version = "1.1.1-unstable-2025-11-17";
+    version = "1.1.1-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-bqf";
-      rev = "ba2b365969d7c2c6301d48e13aeee59568765529";
-      hash = "sha256-pJ1zJxDfekM4Bsu0iF3ramYeoHjqMSd4pHiyhrap41M=";
+      rev = "daa1a130632dc2b05a9a73538bac058dfa4e0b86";
+      hash = "sha256-9LlDewveAy5+QPW++JBhxTvCxfCY8hjdJNT919ZH87w=";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-bqf/";
     meta.hydraPlatforms = [ ];
@@ -11131,12 +11128,12 @@ final: prev: {
 
   nvim-dap-view = buildVimPlugin {
     pname = "nvim-dap-view";
-    version = "0-unstable-2026-01-10";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "igorlfs";
       repo = "nvim-dap-view";
-      rev = "526e597a67e959c9064bf29d5810a490e7cd5c18";
-      hash = "sha256-WXe0pMhUvGcPhsVKjXDpHiysdIp5RzELlMaTpAooI0E=";
+      rev = "b1eadfadf7f161a707a3ebc100fb3989d06eaa29";
+      hash = "sha256-L/ocW4BxS8F/4p1uXmyRKvJoaA8/DFxLl8CyR2WdsUU=";
     };
     meta.homepage = "https://github.com/igorlfs/nvim-dap-view/";
     meta.hydraPlatforms = [ ];
@@ -11300,12 +11297,12 @@ final: prev: {
 
   nvim-hlslens = buildVimPlugin {
     pname = "nvim-hlslens";
-    version = "1.1.0-unstable-2025-11-13";
+    version = "1.1.0-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-hlslens";
-      rev = "425405475300d64de07dec3af60b1f1d31d49230";
-      hash = "sha256-AgNUZjaUrN076oXiS4Bv6NbzScVTlVRiNJuuzyAeZZM=";
+      rev = "be2d7b2be01860b5445a007ff2bc72b29896db6b";
+      hash = "sha256-W+R/GY6a6easPnpndGAb8TuE+jqaYZlqT9ZQUdQnUwQ=";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-hlslens/";
     meta.hydraPlatforms = [ ];
@@ -11963,12 +11960,12 @@ final: prev: {
 
   nvim-spider = buildVimPlugin {
     pname = "nvim-spider";
-    version = "0-unstable-2026-01-06";
+    version = "0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-spider";
-      rev = "965671e7171982fffcb94f9e1489f587f5265426";
-      hash = "sha256-JAclmUgX6Nv+ViBUfBfxKsv/G3/X6GaQMCfflb3kDbs=";
+      rev = "afb7b6db3c79f922873b3fd056ebd8d0ecdef97a";
+      hash = "sha256-UP4l+B+1sYs6GPI2fKsF/QCksXZo3+6h+wLSDnKOmRg=";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-spider/";
     meta.hydraPlatforms = [ ];
@@ -12041,12 +12038,12 @@ final: prev: {
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "1.14.0-unstable-2025-12-20";
+    version = "1.15.0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
-      rev = "b8b44b6a2494d086a9177251a119f9daec6cace8";
-      hash = "sha256-Br+r9f/2o0AkewnGm7kFNfl3uYm1Akkklof0Sm5AL2M=";
+      rev = "ca8d82fff26cb12ced239713e3222f4a9dcd0da0";
+      hash = "sha256-ps4JPO4LHRL9VKAelSuZ0MtvkGMDMIKTyIWRpIf9Yuk=";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-tree.lua/";
     meta.hydraPlatforms = [ ];
@@ -12054,12 +12051,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-01-10";
+    version = "0.10.0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "5a7e5638e7d220575b1c22c8a2e099b52231886e";
-      hash = "sha256-1EPAkKmGorpSkg++9zGEqvBsxDRSOi0B5DQVvv2NW0w=";
+      rev = "15b3416cc1f557c4932468e512a0bd45871167bc";
+      hash = "sha256-C5DjIMMvefNNxsKWAxeeIPs5sehPdO5YKYNXgA006Lo=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.hydraPlatforms = [ ];
@@ -12158,12 +12155,12 @@ final: prev: {
 
   nvim-treesitter-textobjects = buildVimPlugin {
     pname = "nvim-treesitter-textobjects";
-    version = "0-unstable-2026-01-03";
+    version = "0-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-textobjects";
-      rev = "28a3494c075ef0f353314f627546537e43c09592";
-      hash = "sha256-5VeIAW09my+4fqXbzVG7RnLXrjpXAk/g2vd7RbhNws8=";
+      rev = "baa6b4ec28c8be5e4a96f9b1b6ae9db85ec422f8";
+      hash = "sha256-kbnZaUtIKXoBj4tFiQWSpGmI6Doke7PjoetqIhsI8lc=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
     meta.hydraPlatforms = [ ];
@@ -12223,12 +12220,12 @@ final: prev: {
 
   nvim-ufo = buildVimPlugin {
     pname = "nvim-ufo";
-    version = "1.5.0-unstable-2025-10-06";
+    version = "1.5.0-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-ufo";
-      rev = "72d54c31079d38d8dfc5456131b1d0fb5c0264b0";
-      hash = "sha256-VMa09rdDpaiRgD5ORDBjOtqcHTV+czfUY3hCmP9y3e4=";
+      rev = "ab3eb124062422d276fae49e0dd63b3ad1062cfc";
+      hash = "sha256-zISVDb+YwBr5aQ/LdACKJ62eAzvtYVFpon4uh5OjA3A=";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-ufo/";
     meta.hydraPlatforms = [ ];
@@ -12418,12 +12415,12 @@ final: prev: {
 
   obsidian-nvim = buildVimPlugin {
     pname = "obsidian.nvim";
-    version = "3.15.4-unstable-2026-01-10";
+    version = "3.15.4-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "obsidian-nvim";
       repo = "obsidian.nvim";
-      rev = "f6b241fa08d157701b9b0850b1251d98f86b122e";
-      hash = "sha256-Ai7asxMrLulmw3CJXpQAYJWcHICjWDmTgALTFg1qyEU=";
+      rev = "acd73830fe2e8a2e0c234073ca2cb6387d59f37b";
+      hash = "sha256-xq7abpovUo++GpzyfDeO3IKo+hYnbrZZwtYwLsqFNp4=";
     };
     meta.homepage = "https://github.com/obsidian-nvim/obsidian.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12587,12 +12584,12 @@ final: prev: {
 
   one-small-step-for-vimkind = buildVimPlugin {
     pname = "one-small-step-for-vimkind";
-    version = "0-unstable-2025-11-16";
+    version = "0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "jbyuki";
       repo = "one-small-step-for-vimkind";
-      rev = "87eeca2bd4d90a94eed1ef0dbc66885117e7bacb";
-      hash = "sha256-/5/IZYedlfbKzj1vbmpLoerPe9kH8Ee/GvPDM8fGDBs=";
+      rev = "1af6ffb9b5229a856e8090fa2f690e0931a5aace";
+      hash = "sha256-IqyNgMf8hH2KpRY8gTrqREMCZwMNfDRdH/joqhGhjxI=";
     };
     meta.homepage = "https://github.com/jbyuki/one-small-step-for-vimkind/";
     meta.hydraPlatforms = [ ];
@@ -12613,12 +12610,12 @@ final: prev: {
 
   onedark-vim = buildVimPlugin {
     pname = "onedark.vim";
-    version = "0-unstable-2025-09-02";
+    version = "0-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "joshdick";
       repo = "onedark.vim";
-      rev = "68dca198f23ef979dc6a123ad50c598902117232";
-      hash = "sha256-CkGfujVbPXjhFGWSjMl1CQkwZpni3X+DjN7xrI0wpa4=";
+      rev = "47bec7a6196a843dad195d2666c3ac84c6e80c78";
+      hash = "sha256-vb2wGkul/NAjeV4zcpI3e9ozd9YI1LbwK85tq+hTcLA=";
     };
     meta.homepage = "https://github.com/joshdick/onedark.vim/";
     meta.hydraPlatforms = [ ];
@@ -12639,12 +12636,12 @@ final: prev: {
 
   onedarkpro-nvim = buildVimPlugin {
     pname = "onedarkpro.nvim";
-    version = "2.25.0-unstable-2025-12-14";
+    version = "2.26.0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "onedarkpro.nvim";
-      rev = "6b12e00bf5e509e1278a84e2aecf918ca6be9aea";
-      hash = "sha256-pdKULW5Ep56+mkAAS0wY2sZr+i5kSXpvOaSv4bTLVHY=";
+      rev = "743bf248cf238a0625f3a204eecefafcf6281a9f";
+      hash = "sha256-FmGzm6BA4ha99hiHeVvPGJmEkZi/uRk6H4Zj2PUjQvk=";
     };
     meta.homepage = "https://github.com/olimorris/onedarkpro.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12704,12 +12701,12 @@ final: prev: {
 
   opencode-nvim = buildVimPlugin {
     pname = "opencode.nvim";
-    version = "0-unstable-2026-01-10";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "NickvanDyke";
       repo = "opencode.nvim";
-      rev = "e83a9eb1e24aad925769cc7451ba6c2fbe54b400";
-      hash = "sha256-VsNrXbVFYpuSsnxpC61VL3zbwhlRcwhmJbkGlLR0Ryc=";
+      rev = "895956692eca7a1a9c1b299723b11075ef99ecb3";
+      hash = "sha256-KguvhoeO/oVTz28e0ZB/k6MBhwhBfg6OQ4c5U0cI5ow=";
     };
     meta.homepage = "https://github.com/NickvanDyke/opencode.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12795,12 +12792,12 @@ final: prev: {
 
   overseer-nvim = buildVimPlugin {
     pname = "overseer.nvim";
-    version = "2.0.0-unstable-2026-01-02";
+    version = "2.1.0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "overseer.nvim";
-      rev = "3cde0d84bdae56cd119cbf835f764fa30cec384c";
-      hash = "sha256-05i96Ej+NJ160EcXD8sT84P4dQSbTXUfKiXIikozzPA=";
+      rev = "5828bdbd86677497613033c142f0a8624489216f";
+      hash = "sha256-uPQ+hAmagbvSif0XOZ/OW1hobRk82Z7kQXr6nw+WKCk=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/overseer.nvim/";
@@ -12900,12 +12897,12 @@ final: prev: {
 
   papercolor-theme-slim = buildVimPlugin {
     pname = "papercolor-theme-slim";
-    version = "1.0.0-unstable-2025-11-09";
+    version = "1.0.0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "pappasam";
       repo = "papercolor-theme-slim";
-      rev = "b6ad29263346aca63b3358aef8ef9b7460f61e28";
-      hash = "sha256-cijWhORgPb+1V/2vGRCKz4d97zqIlVKF+JywyE3vbeM=";
+      rev = "9f2226aea0efd304521ee0e2e13a2ccfba08c6c5";
+      hash = "sha256-FNSxRwpYtNVl86thUTIoTF81rN4JrlpV2xekF7Hxw0Y=";
     };
     meta.homepage = "https://github.com/pappasam/papercolor-theme-slim/";
     meta.hydraPlatforms = [ ];
@@ -13017,12 +13014,12 @@ final: prev: {
 
   persisted-nvim = buildVimPlugin {
     pname = "persisted.nvim";
-    version = "2.1.1-unstable-2025-08-16";
+    version = "3.0.0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "persisted.nvim";
-      rev = "5063ee8e3589a43eefadcca57496aea01b6170fa";
-      hash = "sha256-hCaD3Wi2Em5tROswxac/he7pxZUEB+VVCuTy4aygiwc=";
+      rev = "4c34da1781e6e2cb52d22d322bc3600070f253e8";
+      hash = "sha256-dr+yIlxmL5HYPqKbd9SiKqEypOh3URFZRE2iWZTRMnQ=";
     };
     meta.homepage = "https://github.com/olimorris/persisted.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13291,12 +13288,12 @@ final: prev: {
 
   project-nvim = buildVimPlugin {
     pname = "project.nvim";
-    version = "0.3.0-1-unstable-2026-01-08";
+    version = "0.4.1-1-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "project.nvim";
-      rev = "0406938a2b874ab42e9711107e176be04dd80828";
-      hash = "sha256-gyRfjUKIqMR+RpuO+V51Ut7p/2l9hIQyrNXaWrOf5As=";
+      rev = "37ca8895aef1cbafba6aed8d7413114d63bbda87";
+      hash = "sha256-Iqglg24mN0athD1u76wzo5t7BE1YsxcAXXPHhNlRct8=";
     };
     meta.homepage = "https://github.com/DrKJeff16/project.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13422,12 +13419,12 @@ final: prev: {
 
   quarto-nvim = buildVimPlugin {
     pname = "quarto-nvim";
-    version = "1.2.5-unstable-2025-08-23";
+    version = "2.0.1-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "quarto-dev";
       repo = "quarto-nvim";
-      rev = "0e9491509b38efbd83d3f41dbfacc7fc4bd40191";
-      hash = "sha256-i8EMO2dfuAKxwgpXn8/kSwRA5s28hZ4mh4Lwv3ittO0=";
+      rev = "cc99501a524b7abf484ed0248cae66ac53f93a13";
+      hash = "sha256-9aOEjz/kNLnZU4pt5jnUnJZ9cUgjq6tyaRXbCymZCA4=";
     };
     meta.homepage = "https://github.com/quarto-dev/quarto-nvim/";
     meta.hydraPlatforms = [ ];
@@ -13448,12 +13445,12 @@ final: prev: {
 
   quicker-nvim = buildVimPlugin {
     pname = "quicker.nvim";
-    version = "1.4.0-unstable-2025-12-23";
+    version = "1.5.0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "quicker.nvim";
-      rev = "771437c3e3672dba9233156e1c2e2fc1888a5fff";
-      hash = "sha256-ce4UxGfM09hh5Z0LN0f9oFTrp0r5TzEi7dkxfuXZmf0=";
+      rev = "fc041830fa7cf093786b0d5990d99cf3c7b0c129";
+      hash = "sha256-cL/BxgmqWE28UVRwoGXz0pSlJREjrQw5/st15SITYeA=";
     };
     meta.homepage = "https://github.com/stevearc/quicker.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13656,12 +13653,12 @@ final: prev: {
 
   remember-nvim = buildVimPlugin {
     pname = "remember.nvim";
-    version = "1.4.1-unstable-2024-06-13";
+    version = "1.5.1-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "vladdoster";
       repo = "remember.nvim";
-      rev = "1b5176283bcf91d052b5755d9ba6e8ce14dfc95b";
-      hash = "sha256-VGgRRLG1nUAye9+yts8CpzdYLwESj8TErrZdnw2KDIk=";
+      rev = "85aff6dc0a5adab088ef6b9210585ded31c32c7b";
+      hash = "sha256-kJABTjY6p+wFlNZ9VLmK5LvusHcbD/0aaZP6yOpR1Zc=";
     };
     meta.homepage = "https://github.com/vladdoster/remember.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13708,12 +13705,12 @@ final: prev: {
 
   render-markdown-nvim = buildVimPlugin {
     pname = "render-markdown.nvim";
-    version = "8.11.0-unstable-2026-01-07";
+    version = "8.11.0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "MeanderingProgrammer";
       repo = "render-markdown.nvim";
-      rev = "73a6ebc842cf81926eb1d424820b800f6f6a1227";
-      hash = "sha256-pM4UaBU2Y5PrnJaAi5l1L4ZOFiKzcgWTeA6NIOzDQ9U=";
+      rev = "ae89236e2389836cf1c3787b2b80d5d8685cc13f";
+      hash = "sha256-F6TMyLYfeq6MVzJaBV9XuXu+4uRDs1YX4b6x2l3xuwE=";
     };
     meta.homepage = "https://github.com/MeanderingProgrammer/render-markdown.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13787,12 +13784,12 @@ final: prev: {
 
   rnvimr = buildVimPlugin {
     pname = "rnvimr";
-    version = "0.5.0-unstable-2025-08-03";
+    version = "0.5.0-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "rnvimr";
-      rev = "c9262da32756362be50753806d6e09c747685295";
-      hash = "sha256-BofzGPG1lUynLC79HMOoIHhjyXDO59bel3WJLHrNAs0=";
+      rev = "8bd6e3ac0ae515c2745a2274dacf2c1cc43b607f";
+      hash = "sha256-oKnJYSG9Ij6Nq9RNoLvSKdVUP/Q/bwcACIBq5YVC50A=";
     };
     meta.homepage = "https://github.com/kevinhwang91/rnvimr/";
     meta.hydraPlatforms = [ ];
@@ -14399,12 +14396,12 @@ final: prev: {
 
   sort-nvim = buildVimPlugin {
     pname = "sort.nvim";
-    version = "2.2.1-unstable-2026-01-08";
+    version = "2.3.0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "sQVe";
       repo = "sort.nvim";
-      rev = "a82b2546e1c6ecb4f24e959fdda6c38bc441c4f4";
-      hash = "sha256-hbKFEpEL5hh/un37/qW+HGpB4mrji7KiHxDxa41XiJk=";
+      rev = "57127706a3a4cbe4b640b5ece3f5af1ffe9c05ce";
+      hash = "sha256-MZKNHe7WUZ0eybWZNzZoloKX83hRLB0y4vvRpqU6GdU=";
     };
     meta.homepage = "https://github.com/sQVe/sort.nvim/";
     meta.hydraPlatforms = [ ];
@@ -15757,12 +15754,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "0-unstable-2026-01-08";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "0a59c2bd40c3859cc62d7a072a9f0c3622fd2d18";
-      hash = "sha256-hbxgR9bw+shSlm+PTJ0Qqt4+i18wV3L26VhZoX0jjhs=";
+      rev = "7dfd6456abd855bed658c9589cf4b784aceab7bc";
+      hash = "sha256-p3wM3oIYna39AtFf9SnuOK1kM6/RWc2ktjo0gE5fn1g=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.hydraPlatforms = [ ];
@@ -15770,12 +15767,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "0-unstable-2026-01-09";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "4da1e84a56193f7a28173019dfc384b67598e1d0";
-      hash = "sha256-K682io0hXBHfgeCK2/cl42eCErK886WodVX2Rc0VLSM=";
+      rev = "3d4aefaa003ad96535a51ff54d579ecd13fbdb0f";
+      hash = "sha256-64z0pj1CbrztbK+c8zJbD2lyDX0FIbUVy1dqyz46f78=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.hydraPlatforms = [ ];
@@ -16137,12 +16134,12 @@ final: prev: {
 
   tsc-nvim = buildVimPlugin {
     pname = "tsc.nvim";
-    version = "2.9.0-unstable-2025-12-19";
+    version = "2.10.1-unstable-2026-01-14";
     src = fetchFromGitHub {
       owner = "dmmulroy";
       repo = "tsc.nvim";
-      rev = "eecf551d69bf683603c77bd31a031873261d0147";
-      hash = "sha256-NpOjtpW6J9tZpEjr4RWvSM2iHxaJ9fGENVY3I2vLDdU=";
+      rev = "e083bcf1e54bc3af7df92b33235efb334e8c782c";
+      hash = "sha256-W48Jfa750jW3mB7ObDVdZXDaZDfbbA46cgMPNkPR6jg=";
     };
     meta.homepage = "https://github.com/dmmulroy/tsc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16358,12 +16355,12 @@ final: prev: {
 
   unified-nvim = buildVimPlugin {
     pname = "unified.nvim";
-    version = "0.0.2-unstable-2025-12-17";
+    version = "0.0.2-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "axkirillov";
       repo = "unified.nvim";
-      rev = "dba480fc448f578bf4ff11989ae4abfcdb84ff39";
-      hash = "sha256-+3swcw2rkg82bWP/0+0I97ZMnJeoxOX11AZtaob0VS8=";
+      rev = "6b9d94b83cdaf7a33afeb1d66a9de386f02d8c55";
+      hash = "sha256-gP54LygzIsmLGzBmuNDsDxgeubC+hOARrAP6/KcRr20=";
     };
     meta.homepage = "https://github.com/axkirillov/unified.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16397,12 +16394,12 @@ final: prev: {
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "0-unstable-2026-01-09";
+    version = "0-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      rev = "0a7a9b09d13bb9dd91c7f30b658145ac783285c4";
-      hash = "sha256-TkVcq+ksgK1q6a4Gi46D1gD7RaB2Ot8STYtAv6WzaBk=";
+      rev = "9fb4b2fceed4f63e1dae34362e617eed97f0a4fc";
+      hash = "sha256-CMGUWUjCqyAJXGsI0/5TY4Xmp9q07Mzoie9wrUN31hc=";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
     meta.hydraPlatforms = [ ];
@@ -16527,12 +16524,12 @@ final: prev: {
 
   venv-selector-nvim = buildVimPlugin {
     pname = "venv-selector.nvim";
-    version = "0-unstable-2025-11-15";
+    version = "0-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "linux-cultist";
       repo = "venv-selector.nvim";
-      rev = "58bae72c84b9f7f864c879ec1896e384296f9ffb";
-      hash = "sha256-+0bpYcb+sHzcxHxBLzNzeSFqk+hfkPhfmp0yxjuhbg4=";
+      rev = "e56bed0eccc80d64ca2ec176cadd489b1bf4ea7d";
+      hash = "sha256-a6mR0cuKtYZqzlGRlfqrrEic82BoPOFPjUPXlPf2m80=";
     };
     meta.homepage = "https://github.com/linux-cultist/venv-selector.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16553,12 +16550,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2025-12-21";
+    version = "0.14-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "98c949c1175363f761d809387d047cb55cde76ff";
-      hash = "sha256-9yR3RU7s22jvgYH7lR/M1Xq5Na3DqjC40G5/n/fPcX4=";
+      rev = "50b86897b07ba9c0efd5b059a42d9f82aadd8dab";
+      hash = "sha256-r5XvAWosAqaZkE6Jg99CEhk175gdUGsqLAyEnmVc/eY=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.hydraPlatforms = [ ];
@@ -17151,12 +17148,12 @@ final: prev: {
 
   vim-autoformat = buildVimPlugin {
     pname = "vim-autoformat";
-    version = "0-unstable-2025-09-08";
+    version = "0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "vim-autoformat";
       repo = "vim-autoformat";
-      rev = "7dd560615df1594e9a674195d0770fc31c208b04";
-      hash = "sha256-YL1Gb+G8jaazO8pYUxCZ1Hbrxh+2eY/elJ710uwqtU8=";
+      rev = "34c5309ab11d175c73d8ab7195a4d831b9f502c4";
+      hash = "sha256-LQVXUmrNOvJr78ULU9/8SRtHec6p9iNUT1YBDuxFYVQ=";
     };
     meta.homepage = "https://github.com/vim-autoformat/vim-autoformat/";
     meta.hydraPlatforms = [ ];
@@ -19649,12 +19646,12 @@ final: prev: {
 
   vim-lsp = buildVimPlugin {
     pname = "vim-lsp";
-    version = "0.1.4-unstable-2026-01-04";
+    version = "0.1.4-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "prabirshrestha";
       repo = "vim-lsp";
-      rev = "cdd07e0ef79949c65a182eab2f2120c9e91c25aa";
-      hash = "sha256-w1HAcDuCKbHpC1HOouokUUMZURjCNjnZIr4rsVmA2XA=";
+      rev = "8163333b00885fb66b8c889d9b58acaba9c27d4d";
+      hash = "sha256-8z97HjQpKU/Nt4uX/u7RaRiWf2VU7srplP+zQ4C11P0=";
     };
     meta.homepage = "https://github.com/prabirshrestha/vim-lsp/";
     meta.hydraPlatforms = [ ];
@@ -19948,12 +19945,12 @@ final: prev: {
 
   vim-moonfly-colors = buildVimPlugin {
     pname = "vim-moonfly-colors";
-    version = "0-unstable-2026-01-10";
+    version = "0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "bluz71";
       repo = "vim-moonfly-colors";
-      rev = "72fab23f286d9989a110516058cc2154e90b3ffa";
-      hash = "sha256-bM8FIROU6akoo0mLHQfDeQPMyC0XErftMLBeQkraBjM=";
+      rev = "5b322b91fe0792d48ef7156af38739ae42fda7d1";
+      hash = "sha256-PpgXBOtYg7W8LHti5tqDdISW3ylvrwu4c+gTpgB2ic8=";
     };
     meta.homepage = "https://github.com/bluz71/vim-moonfly-colors/";
     meta.hydraPlatforms = [ ];
@@ -21639,12 +21636,12 @@ final: prev: {
 
   vim-test = buildVimPlugin {
     pname = "vim-test";
-    version = "2.1.0-unstable-2025-12-19";
+    version = "2.1.0-unstable-2026-01-13";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      rev = "aa619692ff48a3cf3e6bdb893765039488d4e5f3";
-      hash = "sha256-It6u/WVH+eY6OOgb9B8TojjcIYKWj1tQRq0YOcNMMII=";
+      rev = "aaaff58ab897211b9c9bd9967c1340a6fd15d42d";
+      hash = "sha256-q15NhTjlVKA8WI1zZum5OEXxzESq1mZUh5yNzPKWmDY=";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
     meta.hydraPlatforms = [ ];
@@ -22471,12 +22468,12 @@ final: prev: {
 
   vimspector = buildVimPlugin {
     pname = "vimspector";
-    version = "8968291813-unstable-2025-12-31";
+    version = "8968291813-unstable-2026-01-11";
     src = fetchFromGitHub {
       owner = "puremourning";
       repo = "vimspector";
-      rev = "6ff1a3f13324cdf2c28e1a39073865991158f78e";
-      hash = "sha256-K0djzwPsL4H4Rm3Tm0EC9ug/GtDJuFrreCFvBrayQdk=";
+      rev = "409005fac4f014b271ed3526f3c0d08c4d42ed19";
+      hash = "sha256-Kyx3YHOvZ7xagbU4xzumEAshU7oZOssacQBb7bIRu98=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/puremourning/vimspector/";
@@ -22706,12 +22703,12 @@ final: prev: {
 
   whichpy-nvim = buildVimPlugin {
     pname = "whichpy.nvim";
-    version = "0-unstable-2025-05-13";
+    version = "0-unstable-2026-01-15";
     src = fetchFromGitHub {
       owner = "neolooong";
       repo = "whichpy.nvim";
-      rev = "4091361ed224e0e5ae92b2a5c412cb2ca7c26f65";
-      hash = "sha256-ijeQjh+jAlKQRT4Wl5R0YpGSp/pd1uyXfWrsRCAumMY=";
+      rev = "04c6febc26de5883d8d28aae4d6a36ee38308d38";
+      hash = "sha256-RCExX9Eefb2MifAKVhdbSK0CYlBS99l6Ot5onjAsbl4=";
     };
     meta.homepage = "https://github.com/neolooong/whichpy.nvim/";
     meta.hydraPlatforms = [ ];
@@ -23045,12 +23042,12 @@ final: prev: {
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "13.1.3-unstable-2026-01-10";
+    version = "13.1.3-unstable-2026-01-16";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "4a8bd3284708e11e48bcd865892902a46abdcce0";
-      hash = "sha256-sxCOzQJPSP9Jbs4CUCvDKpmUyYPsVmUdQ7ySqi0wf8c=";
+      rev = "827aa16e9384cf55ee4fe820e205975b9d4a1cd6";
+      hash = "sha256-l3VqdoDodkQx9I65MtTs+Ni2BUqeGjr599rcbpXhI+E=";
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
     meta.hydraPlatforms = [ ];
@@ -23214,12 +23211,12 @@ final: prev: {
 
   zotcite = buildVimPlugin {
     pname = "zotcite";
-    version = "0-unstable-2026-01-10";
+    version = "0-unstable-2026-01-12";
     src = fetchFromGitHub {
       owner = "jalvesaq";
       repo = "zotcite";
-      rev = "483e7b9d12449b24d846209dcc648d4de1934a4e";
-      hash = "sha256-BxrFTRTFi4cyEFqRO/dN+rE5JuqeXrBDsH9LtcsRVmA=";
+      rev = "8a75e2961a600653e30a040d5699b48dfcc03b7d";
+      hash = "sha256-iz0xbOKPYF4UJheo8XXsQ6zvv+HA/CRaXHOOeGhYws8=";
     };
     meta.homepage = "https://github.com/jalvesaq/zotcite/";
     meta.hydraPlatforms = [ ];
