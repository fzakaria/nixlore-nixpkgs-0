From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hk: 2.13.0 -> 2.14.0
Date: Mon, 30 Nov 2026 07:18:38 +0000
Message-ID: <595433.patch.785c27423215@nixpkgs.nixlore.dev>
In-Reply-To: <595433@nixpkgs.nixlore.dev>
References: <595433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595433/commits/785c274232151f7cfbbdf1d3f360393200150624
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index bc3d2d139169..778b5afb4ea0 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hk";
-  version = "2.13.0";
+  version = "2.14.0";
 
   __structuredAttrs = true;
 
@@ -28,10 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "hk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HaK3vVE2ETdVkg9nhujJoWKh3ouZjli4Ol7lOxRqYZE=";
+    hash = "sha256-Fi6F6WNbEyVl89CyoLoJnnF/OfrMb3L8e6vYXvTNjSM=";
   };
 
-  cargoHash = "sha256-qlARVJhHrE4oDBQo0RIAd3n/bjJDMbEWogcN/9ziok8=";
+  cargoHash = "sha256-aSjZoUY1IYPfNB8RIfilGk9eLOQMsFJmRFwobixLxU4=";
 
   nativeBuildInputs = [
     installShellFiles
