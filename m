From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] lazygit: 0.62.1 -> 0.62.2
Date: Tue, 03 Nov 2026 19:01:09 +0000
Message-ID: <582794.patch.7d74baa7664d@nixpkgs.nixlore.dev>
In-Reply-To: <582794@nixpkgs.nixlore.dev>
References: <582794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582794/commits/7d74baa7664daf2b2e2e3f5df2a9df9be923e884
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jesseduffield/lazygit/releases/tag/v0.62.2
Diff: https://github.com/jesseduffield/lazygit/compare/v0.62.1...v0.62.2
(cherry picked from commit d34fd8db7579f69f9f58b05f18d2fd7235fe7d2c)
---
 pkgs/by-name/la/lazygit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 6ce5b4d2238f..139fdd1d49c1 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazygit";
-  version = "0.62.1";
+  version = "0.62.2";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazygit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JBSsLfng0W7uIbm6Jl/uDqYkl9cP+snbmDV9a83ZnR8=";
+    hash = "sha256-V/dW7zx3D+RuYLqvTvblc93qrpwHB/wnysGdKS5FhoA=";
   };
 
   vendorHash = null;
