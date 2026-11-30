From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso: 0.8.3 -> 0.8.4
Date: Mon, 30 Nov 2026 15:53:02 +0000
Message-ID: <595630.patch.f674a2fb8ba0@nixpkgs.nixlore.dev>
In-Reply-To: <595630@nixpkgs.nixlore.dev>
References: <595630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595630/commits/f674a2fb8ba0723f5229242ce4919a0b099dc331
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
index cc3f31b546cc..21e8724d763d 100644
--- a/pkgs/by-name/tu/turso/package.nix
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -9,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turso";
-  version = "0.8.3";
+  version = "0.8.4";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tursodatabase";
     repo = "turso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wUbRmGo4eQtwKXm/tGyxyqJOeqwG1EWBjuCyfp7mVzQ=";
+    hash = "sha256-i1bck9IswWb/BsFET5n6sQdLhWM8U9EAXh7w/oO0Mq0=";
   };
 
-  cargoHash = "sha256-7AoiZAX9wKlPUVhb5HH4b9u8xT0EZ2OksHNMZQVcTjs=";
+  cargoHash = "sha256-adgtGzr58dP88xfC3341/075IB0/+HkvlP+CfymYo+4=";
 
   cargoBuildFlags = [
     "--bin"
