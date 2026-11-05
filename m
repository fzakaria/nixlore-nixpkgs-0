From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.1.30 -> 0.2.0
Date: Thu, 05 Nov 2026 14:29:38 +0000
Message-ID: <583635.patch.48448478f76a@nixpkgs.nixlore.dev>
In-Reply-To: <583635@nixpkgs.nixlore.dev>
References: <583635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583635/commits/48448478f76a8d054d2f8ba7a9526df3ff26c186
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index 2891f11b3902..fa79de5c585d 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -16,7 +16,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.1.30";
+  version = "0.2.0";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mGY4efAUOydHVPSQfVmadpla6cnQYEgK6CpZHJzbz3A=";
+    hash = "sha256-lQsKX0mj9MRW06kGTVRw4CsuY7+CNA/MfdmF88dJAlE=";
   };
 
-  cargoHash = "sha256-JxY41Z5HvfsgFdWH5Ec4WQ4SMYy8M3h9al3GxDyTaSY=";
+  cargoHash = "sha256-ZckDvQFoQ6JchmBcpfto/qQ2s1m4pXspal3OXY/uVAs=";
 
   nativeBuildInputs = [
     cmake
