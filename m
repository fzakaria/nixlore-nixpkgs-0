From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] qui: 1.31.1 -> 1.32.0
Date: Tue, 24 Nov 2026 09:27:46 +0000
Message-ID: <592503.patch.6e9809a45a66@nixpkgs.nixlore.dev>
In-Reply-To: <592503@nixpkgs.nixlore.dev>
References: <592503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592503/commits/6e9809a45a66c1607c95317f55742d8e42aff218
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a981dd2c812bd4b5bddd2c5d1a980d8353bd0329)
---
 pkgs/by-name/qu/qui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 68cd073fba01..c029f8994698 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -15,12 +15,12 @@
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
@@ -57,7 +57,7 @@ buildGo127Module (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-DZ1JAC485qDOlk6+bSp/5HY30MclP6cINWmDJ8mEZ4Y=";
+  vendorHash = "sha256-9ZfUUgVDcIvHLgeMbyGnVI/i9oicS6Ny9+HOzK1VP4o=";
 
   preBuild = ''
     cp -r ${finalAttrs.qui-web}/* web/dist
