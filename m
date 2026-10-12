From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] di-tui: 1.15.0 -> 1.15.1
Date: Mon, 12 Oct 2026 19:11:35 +0000
Message-ID: <573320.patch.4f5f9df76005@nixpkgs.nixlore.dev>
In-Reply-To: <573320@nixpkgs.nixlore.dev>
References: <573320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573320/commits/4f5f9df76005a94894b88ca444b7e15d0bc5f115
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/di-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/di-tui/package.nix b/pkgs/by-name/di/di-tui/package.nix
index bb535015ed2b..fe403dcdfad1 100644
--- a/pkgs/by-name/di/di-tui/package.nix
+++ b/pkgs/by-name/di/di-tui/package.nix
@@ -6,14 +6,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "di-tui";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromGitea {
     domain = "code.adriano.fyi";
     owner = "me";
     repo = "di-tui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3dYcecrDSfd5sP5PjkagbFt2RmhaQSVw6kMt9J7wyeM=";
+    hash = "sha256-Y9WyGRDyXVN1mP7BueYnH+XLzKSWYhPhnbxTxpuuVDQ=";
   };
 
   vendorHash = "sha256-b7dG0nSjPQpjWUbOlIxWudPZWKqtq96sQaJxKvsQT9I=";
