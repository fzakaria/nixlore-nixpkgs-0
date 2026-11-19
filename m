From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hk: 2.11.1 -> 2.13.0
Date: Thu, 19 Nov 2026 02:18:00 +0000
Message-ID: <590200.patch.bd0c34210f4c@nixpkgs.nixlore.dev>
In-Reply-To: <590200@nixpkgs.nixlore.dev>
References: <590200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590200/commits/bd0c34210f4c0c67a1f54cd65d1bfba593124f2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index 7a05b3f5aefd..bc3d2d139169 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hk";
-  version = "2.11.1";
+  version = "2.13.0";
 
   __structuredAttrs = true;
 
@@ -28,10 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "hk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-92RZr2ldltEziMAVbJkjkhZ8JjQkgwi4ArbnCfA/AcA=";
+    hash = "sha256-HaK3vVE2ETdVkg9nhujJoWKh3ouZjli4Ol7lOxRqYZE=";
   };
 
-  cargoHash = "sha256-CGZcs1aYCLpw3tPgf6rf4yt6G2XxivcQOYLtB1KSzCk=";
+  cargoHash = "sha256-qlARVJhHrE4oDBQo0RIAd3n/bjJDMbEWogcN/9ziok8=";
 
   nativeBuildInputs = [
     installShellFiles
