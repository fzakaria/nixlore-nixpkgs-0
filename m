From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gp2c: 0.0.14pl1 -> 0.0.15
Date: Fri, 16 Oct 2026 08:26:30 +0000
Message-ID: <574758.patch.f465dad0d948@nixpkgs.nixlore.dev>
In-Reply-To: <574758@nixpkgs.nixlore.dev>
References: <574758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574758/commits/f465dad0d948dd24fe4482e018f639da32bb60ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gp2c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gp2c/package.nix b/pkgs/by-name/gp/gp2c/package.nix
index 35b802f6460b..d1fb5834ca5e 100644
--- a/pkgs/by-name/gp/gp2c/package.nix
+++ b/pkgs/by-name/gp/gp2c/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gp2c";
-  version = "0.0.14pl1";
+  version = "0.0.15";
 
   src = fetchurl {
     url = "https://pari.math.u-bordeaux.fr/pub/pari/GP2C/${pname}-${version}.tar.gz";
-    hash = "sha256-JFzgIP14Ytwoifhmzu8VI6SVPxm/Hl3D20SYi14HJrw=";
+    hash = "sha256-Zav0CBYF2Rua780Nit0WGMeZvRH9ckB4DNBkLuwYnm0=";
   };
 
   buildInputs = [
