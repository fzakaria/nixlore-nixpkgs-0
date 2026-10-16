From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: 1.31.1 -> 1.32.0
Date: Fri, 16 Oct 2026 10:15:37 +0000
Message-ID: <574787.patch.a981dd2c812b@nixpkgs.nixlore.dev>
In-Reply-To: <574787@nixpkgs.nixlore.dev>
References: <574787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574787/commits/a981dd2c812bd4b5bddd2c5d1a980d8353bd0329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 8281b71991ed..345b6d18af80 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -14,12 +14,12 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "qui";
-  version = "1.31.1";
+  version = "1.32.0";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NaJSVOkmzvnE6/kKYsRF/6Gf0vTge7hvEHQ/+dHRchk=";
+    hash = "sha256-xMyZ2TDDKYObl1DpcrSn2UnhXBOQktJKFmK2C+zrfqY=";
   };
 
   qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
@@ -55,7 +55,7 @@ buildGo127Module (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-DZ1JAC485qDOlk6+bSp/5HY30MclP6cINWmDJ8mEZ4Y=";
+  vendorHash = "sha256-9ZfUUgVDcIvHLgeMbyGnVI/i9oicS6Ny9+HOzK1VP4o=";
 
   preBuild = ''
     cp -r ${finalAttrs.qui-web}/* web/dist
