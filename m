From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drbd-utils: 9.33.0 -> 9.34.0
Date: Fri, 01 May 2026 19:03:20 +0000
Message-ID: <515578.patch.a4f827774712@nixpkgs.nixlore.dev>
In-Reply-To: <515578@nixpkgs.nixlore.dev>
References: <515578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515578/commits/a4f827774712e95af76e449a77f803b3407721bd
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birkb@users.noreply.github.com>
---
 pkgs/os-specific/linux/drbd/utils.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/utils.nix b/pkgs/os-specific/linux/drbd/utils.nix
index 6f365c9e3a59..1f571f590584 100644
--- a/pkgs/os-specific/linux/drbd/utils.nix
+++ b/pkgs/os-specific/linux/drbd/utils.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
-  version = "9.33.0";
+  version = "9.34.0";
 
   src = fetchurl {
     url = "https://pkg.linbit.com/downloads/drbd/utils/drbd-utils-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Ij/gfQtkbpkbM7qepBRo+aZvkDVi59p2bdD8a06jPbk=";
+    hash = "sha256-cGPmRRBWtsUbGrKeGjMyETEobRGu6jy59JFFizymPas=";
   };
 
   nativeBuildInputs = [
