From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: rename maintainer `bpeetz` to `soispha`
Date: Thu, 05 Nov 2026 23:33:02 +0000
Message-ID: <583818.patch.d4b1dceac47a@nixpkgs.nixlore.dev>
In-Reply-To: <583818@nixpkgs.nixlore.dev>
References: <583818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583818/commits/d4b1dceac47a3150fdc9a48b2fa691a5ff311633
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/landrun/package.nix   | 2 +-
 pkgs/by-name/li/licensure/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/landrun/package.nix b/pkgs/by-name/la/landrun/package.nix
index 05eab22d5c55..5918cd78061b 100644
--- a/pkgs/by-name/la/landrun/package.nix
+++ b/pkgs/by-name/la/landrun/package.nix
@@ -105,7 +105,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [
       lib.maintainers.fliegendewurst
-      lib.maintainers.bpeetz
+      lib.maintainers.soispha
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/li/licensure/package.nix b/pkgs/by-name/li/licensure/package.nix
index f720d5561717..c3ce0ca49361 100644
--- a/pkgs/by-name/li/licensure/package.nix
+++ b/pkgs/by-name/li/licensure/package.nix
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/chasinglogic/licensure";
     license = lib.licenses.gpl3Plus;
     mainProgram = "licensure";
-    maintainers = [ lib.maintainers.bpeetz ];
+    maintainers = [ lib.maintainers.soispha ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
