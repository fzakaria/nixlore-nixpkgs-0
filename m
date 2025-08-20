From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transito: 0.9.1 -> 0.10.0
Date: Wed, 20 Aug 2025 15:24:06 +0000
Message-ID: <435303.patch.7c1179895554@nixpkgs.nixlore.dev>
In-Reply-To: <435303@nixpkgs.nixlore.dev>
References: <435303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435303/commits/7c1179895554ed6840ee283a95dd8752cd013d53
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~mil/transito/refs/v0.10.0
---
 pkgs/by-name/tr/transito/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index a87a00f33753..0b955f2f274b 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -13,15 +13,15 @@
 
 buildGoModule rec {
   pname = "transito";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromSourcehut {
     owner = "~mil";
     repo = "transito";
     rev = "v${version}";
-    hash = "sha256-5aG/hmpUAN2qYxpqMKLl2WnYgR/sPdtAwLGkFXVyrNs=";
+    hash = "sha256-87U9RdlP260ApkGJB3dLitxAdY3I9nWrukxzRnwuJ2E=";
   };
-  vendorHash = "sha256-7QMO+/f+yc5GfxvDLIXuf+QT2cAmbgI6iQqWmQIkMMA=";
+  vendorHash = "sha256-mgvfrNKvdjLa7O0oTSec8u3eHHU66ZDqpKzNeeyy2J0=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
@@ -66,6 +66,7 @@ buildGoModule rec {
       GTFS data, to name a few: Lisbon, NYC, Brussels, Krakow, and Bourges.
     '';
     homepage = "https://git.sr.ht/~mil/transito";
+    changelog = "https://git.sr.ht/~mil/transito/refs/v${version}";
     license = licenses.gpl3Plus;
     maintainers = [ maintainers.McSinyx ];
     mainProgram = "transito";
