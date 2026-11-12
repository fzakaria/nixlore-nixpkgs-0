From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins: update on 2026-11-12
Date: Thu, 12 Nov 2026 10:10:48 +0000
Message-ID: <587108.patch.f5378e1557a9@nixpkgs.nixlore.dev>
In-Reply-To: <587108@nixpkgs.nixlore.dev>
References: <587108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587108/commits/f5378e1557a9930429a2462c255cb1ac3b7acbd9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 78 +++++++++----------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0f94e7621cf2..286e76a8597a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-11-06";
+    version = "0-unstable-2026-11-12";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "d3e2250efab001fba40d2226361c0060ccf18fd6";
-      hash = "sha256-GYNnb+h8zjOjYhX7rZKlxGBgFZd8qzRBEaNkZPPSSqk=";
+      rev = "13a365fa7a893891fe8724390ad7e608d1c1c59b";
+      hash = "sha256-bMWWfbUtZxudy9R2Od/VnjNjBbQoCX0wNVp7UEM6pdU=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -1639,12 +1639,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "0-unstable-2026-11-03";
+    version = "0-unstable-2026-11-12";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "bd9ad214eaeefec5f937cb49effc3c0ffb2f57ac";
-      hash = "sha256-NmHpdi8r5eVl3NFVENLRuu0Xfee3SbE2yRtqBsgZB7U=";
+      rev = "c00467b7df50cc70004f6518c7da71032dc6e258";
+      hash = "sha256-yB79OANjv+tVGwfUW1AkwmOz+DmXlIyYksDouF1SReQ=";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-11-05";
+    version = "0.0.82-unstable-2026-11-10";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "9cf0faed878376d4b43e437bb42ff2a5ef532372";
-      hash = "sha256-5CEONi4vsNjbfOZTWml4y//xH3+bRWUNaPlbA+uOMCU=";
+      rev = "a5759a8307bdd0a9c2972239e38fbd2961dab3fa";
+      hash = "sha256-aFAsHZ4fJ+KGRRVDPhkgfsmAA+Ce2W2ekjgojRECm8M=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5560,12 +5560,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-11-08";
+    version = "0-unstable-2026-11-09";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "9b4a5563f688729ccc0001028104e345594c76b3";
-      hash = "sha256-BMMRbCt9hRnOX1DGW0nwMzMDiBpfo5XicRJ1wPrskiA=";
+      rev = "b44a8672706c14298876330bc405271220af6aa0";
+      hash = "sha256-k6F63mJ6pMVgtjiA9/gaLqhCatXCmRNJu/EBkX/NzAU=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5883,12 +5883,12 @@ final: prev: {
 
   executor-nvim = buildVimPlugin {
     pname = "executor.nvim";
-    version = "0-unstable-2026-09-15";
+    version = "0-unstable-2026-11-10";
     src = fetchFromGitHub {
       owner = "google";
       repo = "executor.nvim";
-      rev = "f40ff80b0831c34e8feae92b996477b4bba67764";
-      hash = "sha256-UaBqJzR+s4DgtMJ2JDKhr+jJekPr8LspQvVdfgU9x/8=";
+      rev = "e1022b0624ac3c9b5dd31adaa78bb0ec44c1edec";
+      hash = "sha256-U69EyN15Ois0FRX4vmPiSQ5v0m50pbTm8DolbD/3dJM=";
     };
     meta.homepage = "https://github.com/google/executor.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -9749,12 +9749,12 @@ final: prev: {
 
   markdown-nvim = buildVimPlugin {
     pname = "markdown.nvim";
-    version = "0-unstable-2026-10-31";
+    version = "0-unstable-2026-11-11";
     src = fetchFromGitHub {
       owner = "tadmccorkle";
       repo = "markdown.nvim";
-      rev = "4cb3e67fe8fc19a49fb3e90aa180b0ebba550a38";
-      hash = "sha256-5tF9pXQp6xjsAMl8HW2LRO+EzsRAmsnfmDskO4Iwhlw=";
+      rev = "c2d9a9270825b92ad621a0f228e14077f6d9e248";
+      hash = "sha256-A8g6nV7f7Z2vw7+JF+ZkZraeuTJc3FHr885cEkZePrQ=";
     };
     meta.homepage = "https://github.com/tadmccorkle/markdown.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11318,12 +11318,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-11-07";
+    version = "1.4.0-unstable-2026-11-12";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "69b4caf88d5ae77b8cc21a599ec988ef725e8abd";
-      hash = "sha256-NNIIg2XwsHGUYngnXUZGXNnm4LExL0HjQ3SQ8aZJM30=";
+      rev = "5525b5fd18d81d1e4109e1f513c415b6023502c9";
+      hash = "sha256-o3Se02D7e3bQp8KPm2BAWoAEJbioOpUlFZ0vrL6Qn2o=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11402,12 +11402,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-11-05";
+    version = "3.0.0-unstable-2026-11-11";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "ba2f33b64b996ff5530c4c45a3c432fb63aaa95b";
-      hash = "sha256-TOYewUYlNdfYSlq9I2fM2vbvA9MWPHveYZ5fKRKRKoA=";
+      rev = "aa99b440b266bcf7e03399f149ed46f981555fa3";
+      hash = "sha256-cTGyVY/2h44Yu2CwABtYY8BhEda/XwdsgYuAUidrIIs=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12579,12 +12579,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "0-unstable-2026-10-31";
+    version = "0-unstable-2026-11-11";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "8cbf0dc1883b20a1df114149c187d250f0af0853";
-      hash = "sha256-nL3kAPBUyOqfjgXZ3kALTD5aevOtYZz7fUpdutR175k=";
+      rev = "efb7edef6789548fd02ac88b8d47b3e344031c53";
+      hash = "sha256-n8Hi6KaeKIeq8lkGJwgT7fljkCnOmNYiAs2ZSD8sDZc=";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -12872,11 +12872,11 @@ final: prev: {
 
   nvim-dap-disasm = buildVimPlugin {
     pname = "nvim-dap-disasm";
-    version = "0-unstable-2026-06-14";
+    version = "0-unstable-2026-11-10";
     src = fetchgit {
       url = "https://codeberg.org/Jorenar/nvim-dap-disasm";
-      rev = "b86a1e3f03f268635f9b362ccc8ffa5f240dd25d";
-      hash = "sha256-hkoFEH8UoAzWOue1YTrHCQn7/N54fXsHpOZ5xAaSbIw=";
+      rev = "8aed212c9fbd5516048c90e1cedc163b27a507e8";
+      hash = "sha256-sdIe6EEV57elRxZVMLM7aTppI82bxwq3SizKCumqc/s=";
     };
     meta.homepage = "https://codeberg.org/Jorenar/nvim-dap-disasm";
     meta.license = unfree;
@@ -18320,12 +18320,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "1.0.0-unstable-2026-11-03";
+    version = "1.0.0-unstable-2026-11-12";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "e6e371cc583ef33436743052283c152e778b34bb";
-      hash = "sha256-3paX7fl0O530IK1JfDRk8eW8O4GGuN/6hhze9xDJRjw=";
+      rev = "81a7164d96fe65130118fa1c1b2ca31500364580";
+      hash = "sha256-g8TzvFr7xYL101vlDem+UUtS1xcxjvJ791Owp3c2KIM=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18334,12 +18334,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "01-unstable-2026-11-03";
+    version = "01-unstable-2026-11-12";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "cd11247c404739be0c4a77042e862c3a3967eb26";
-      hash = "sha256-rW667FCYbNphWZSuYfmnTm4tZzzcWylRCZtNImtPtm8=";
+      rev = "21e92ddf942b95009da8087335b0586efeb27eb1";
+      hash = "sha256-5Um2F9PoLRjsIl60QOYbhTQwpqRGNBlLXDXBOnrveTM=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.license = unfree;
@@ -19262,12 +19262,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2026-11-03";
+    version = "0.14-unstable-2026-11-10";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "4e1b4d37d59e4da563544b35878a1d02b7298218";
-      hash = "sha256-VQtOxMTzS0bZ5alVauGz9uRfo2p8p1qpOAOdtxCuMZg=";
+      rev = "058815a0b9ade5fb6398637629a77c16c20675ce";
+      hash = "sha256-FbPYE1c4WFlRHNC7lcD1z4M7tEMrykOqyaCW1qg/wo4=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.license = unfree;
