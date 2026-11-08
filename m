From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazygit: 0.66.2 -> 0.66.3
Date: Sun, 08 Nov 2026 08:30:11 +0000
Message-ID: <584861.patch.3d2f10761f5c@nixpkgs.nixlore.dev>
In-Reply-To: <584861@nixpkgs.nixlore.dev>
References: <584861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584861/commits/3d2f10761f5c755de2549a10fac0e700e1e69960
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jesseduffield/lazygit/releases/tag/v0.66.3
Diff: https://github.com/jesseduffield/lazygit/compare/v0.66.2...v0.66.3
(cherry picked from commit 51c8c07a031b7eafa29a045b4b5c01a178d73d60)
---
 pkgs/by-name/la/lazygit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 7c4b397b18a9..a94383c081e4 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lazygit";
-  version = "0.66.2";
+  version = "0.66.3";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazygit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZjbaMLHUInTe9heLfQxnU4+rBqZry1ciENJXqpvq9rU=";
+    hash = "sha256-L1L6ElQIGU1NgUdtDre60zGtZDScWFl8ioj/yuk/SmE=";
   };
 
   vendorHash = null;
