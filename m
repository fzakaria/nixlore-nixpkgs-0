From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: 0.61.0 -> 0.62.0
Date: Mon, 16 Nov 2026 22:09:57 +0000
Message-ID: <589199.patch.aa6616da7fea@nixpkgs.nixlore.dev>
In-Reply-To: <589199@nixpkgs.nixlore.dev>
References: <589199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589199/commits/aa6616da7feaccd69f00d90d35ccb297c583c758
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vectordotdev/vector/releases/tag/v0.62.0
---
 pkgs/by-name/ve/vector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index b7a4015463a6..0b195fb410e1 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -28,13 +28,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
-  version = "0.61.0";
+  version = "0.62.0";
 
   src = fetchFromGitHub {
     owner = "vectordotdev";
     repo = "vector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mbfD8mcn3O+dewq7VG9l3es6za0C47pk1xxBRDm2ybs=";
+    hash = "sha256-6036j5ZmzVQVwqxlyguGm3gU2SMvU5ufUe4ZXJZKupo=";
   };
 
   cargoPatches = [
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./mongodb-metrics-system-ca.patch
   ];
 
-  cargoHash = "sha256-FOqW75iqSbYtPmVefUKIlkzzrS4AmR3wxzSMFqfAf8s=";
+  cargoHash = "sha256-L5IFgM/xC3fIXylASYGSMUvAER67dRAyGQhZhuBgdkA=";
 
   # cargo-auditable passes Vector's aws-config feature to vdev, which has no such feature.
   auditable = false;
