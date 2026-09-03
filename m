From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vimPlugins.nvim-treesitter: update grammars
Date: Thu, 03 Sep 2026 09:35:13 +0000
Message-ID: <559468.patch.c131d3f2484a@nixpkgs.nixlore.dev>
In-Reply-To: <559468@nixpkgs.nixlore.dev>
References: <559468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559468/commits/c131d3f2484a23cae965908ca0209128ad9624a2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 60 +++++++++----------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index c93c805c5366..d7818d6bbf39 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -808,12 +808,12 @@
     };
     fish = buildGrammar {
       language = "fish";
-      version = "0.0.0+rev=f435b0b";
+      version = "0.0.0+rev=b7f1d68";
       src = fetchFromGitHub {
         owner = "ram02z";
         repo = "tree-sitter-fish";
-        rev = "f435b0bd772578c70e5d158b85267bb886316f88";
-        hash = "sha256-9an4YAz2QKC3yAJ5/tOfmqOJViGATz7+NhKuZpr4oC4=";
+        rev = "b7f1d682941e0c62dfcd6bf9ef481638351bab16";
+        hash = "sha256-sYMpina6sLQcxH49tgHq12wCh6jDmOGczpteSTDQSsU=";
       };
       meta.homepage = "https://github.com/ram02z/tree-sitter-fish";
     };
@@ -966,12 +966,12 @@
     };
     gitcommit = buildGrammar {
       language = "gitcommit";
-      version = "0.0.0+rev=49715a9";
+      version = "0.0.0+rev=a87878a";
       src = fetchFromGitHub {
         owner = "gbprod";
         repo = "tree-sitter-gitcommit";
-        rev = "49715a9e6f19ce3d33b875aacdd6ad8ddaee0ffe";
-        hash = "sha256-LMo+NufYbxb8G3ZCKNvtPHafTVHRM4HrZr7kjSkHjrw=";
+        rev = "a87878a27b78f75ba59df5bb2fbe36ce88c319ab";
+        hash = "sha256-6kBoXBdXxTnoEiEAlKwop9qYbSST12H1AfiSftG4zwo=";
       };
       meta.homepage = "https://github.com/gbprod/tree-sitter-gitcommit";
     };
@@ -1887,12 +1887,12 @@
     };
     matlab = buildGrammar {
       language = "matlab";
-      version = "0.0.0+rev=c9ef947";
+      version = "0.0.0+rev=f03d034";
       src = fetchFromGitHub {
         owner = "acristoffers";
         repo = "tree-sitter-matlab";
-        rev = "c9ef947ec67fb6b500d5def4f5e09b56990a9f91";
-        hash = "sha256-PjOJSMWQ0z8vVE38OdFgloFDMbKr/SVOYFTy0krtgRQ=";
+        rev = "f03d0347acd8bb05d4edd8c845ac1718729e1fad";
+        hash = "sha256-WfBh8/wWfpUFjH/VdGuVqWDGrvmvmFRW7lTbMCjWJ6U=";
       };
       meta.homepage = "https://github.com/acristoffers/tree-sitter-matlab";
     };
@@ -1931,12 +1931,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=e9f60f9";
+      version = "0.0.0+rev=7b122fe";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "e9f60f952a8807f5769c51de14e44625c24a00f8";
-        hash = "sha256-sjTGATP+hddYi1Hg6dF30P0RNlCSXIWXx+aUHEtk7wg=";
+        rev = "7b122fe9c346bd5826c8a53e344435bd2036de44";
+        hash = "sha256-ZoFWPFuq2rbtTpo7CBUWzcfnNcowh7nAM2mgpsYGsOg=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2325,12 +2325,12 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=5a256fe";
+      version = "0.0.0+rev=176563b";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "5a256fe3b6be3bd2ea4d03e1213d847c7093c2e1";
-        hash = "sha256-d1FU6NQs+9MPpeUBerXDghly4B9JfOTjK7Wc+ugypC0=";
+        rev = "176563b253d83c4d64ae900fe0d34dfbeb735772";
+        hash = "sha256-18jVtg83xdNZIAOQm8w7WOGo2uMtM+sYgLd64Fwr7Kg=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
     };
@@ -2703,12 +2703,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=d699806";
+      version = "0.0.0+rev=db390f3";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "d69980656ee2be375596d9d013d64e1d29aa7d8f";
-        hash = "sha256-eENBlIE3lXGCBNuYWqRQaHzdUXlHbqWeq6aBO/OD+Is=";
+        rev = "db390f312a54b04b13790e1767bfac32665c17ac";
+        hash = "sha256-3RVv9bI0KUBWehf2+x9ZRHFrfUabyq2zK/G3SjNdAes=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2874,12 +2874,12 @@
     };
     sourcepawn = buildGrammar {
       language = "sourcepawn";
-      version = "0.0.0+rev=d6c8a08";
+      version = "0.0.0+rev=2ef2d38";
       src = fetchFromGitHub {
         owner = "nilshelmig";
         repo = "tree-sitter-sourcepawn";
-        rev = "d6c8a0801f3becf95cc232003b53c82f9267e8b7";
-        hash = "sha256-FmVOiJDOGDgw/Uju1PZZkG7hsy/6u3XTRUCycpbZ7M8=";
+        rev = "2ef2d389c29b952f8b23909783f7d3c7972046f5";
+        hash = "sha256-IJy2Fqkbupai/BufZOW2BFauxpLcroud1/FaOxZ7LHc=";
       };
       meta.homepage = "https://github.com/nilshelmig/tree-sitter-sourcepawn";
     };
@@ -3029,12 +3029,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=172ada1";
+      version = "0.0.0+rev=45e8dcd";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "172ada1cc4117d0260d9340680b4134adba2bc2c";
-        hash = "sha256-6N4w0fMpc2e/D3/2rxNbO9e/MJzrgbZwTbVQrUlgkpw=";
+        rev = "45e8dcdf09d67e63b6e1f7d47e9ac7d123a34269";
+        hash = "sha256-ihdy7NgJO8fpcVl3AToh2WnWkINM3lf4sAs0GqEYWzY=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3271,12 +3271,12 @@
     };
     twig = buildGrammar {
       language = "twig";
-      version = "0.0.0+rev=f9cb122";
+      version = "0.0.0+rev=123604a";
       src = fetchFromGitHub {
         owner = "gbprod";
         repo = "tree-sitter-twig";
-        rev = "f9cb122b42894a38bef0fb2783be1ad9885f2ed7";
-        hash = "sha256-R2pGScAV+smemwVNKgnSamNAM8otT/eaJ7LgQi+U22k=";
+        rev = "123604ae41362be81061ddf9dc984757a7b1bd38";
+        hash = "sha256-rNH9vUJ5OHD/LaXln+OraCb4w9IA0SJGnz95xfbJrMc=";
       };
       meta.homepage = "https://github.com/gbprod/tree-sitter-twig";
     };
@@ -3417,12 +3417,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=f87f5e4";
+      version = "0.0.0+rev=645e856";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "f87f5e4874dd05efb7a8ccf0a337b14c48d20903";
-        hash = "sha256-/pJC3AYOF3rwMFfDmmkt7HMFdNxkA9iDENCovw46vcY=";
+        rev = "645e85656bf3885311ba3b9b2498e50dee27886f";
+        hash = "sha256-H+kp1sWF51f6itAdZOzC/AXkwyhC5A0sa/lEhHAYkCc=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };
