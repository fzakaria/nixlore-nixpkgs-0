From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tboot: 1.11.9 -> 1.11.10
Date: Fri, 29 May 2026 00:46:06 +0000
Message-ID: <525403.patch.d96498a47b37@nixpkgs.nixlore.dev>
In-Reply-To: <525403@nixpkgs.nixlore.dev>
References: <525403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525403/commits/d96498a47b377d7ccaea14bb8c4035aa3cc79669
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tboot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tb/tboot/package.nix b/pkgs/by-name/tb/tboot/package.nix
index 299eb303175a..d96f32f7fe24 100644
--- a/pkgs/by-name/tb/tboot/package.nix
+++ b/pkgs/by-name/tb/tboot/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tboot";
-  version = "1.11.9";
+  version = "1.11.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/tboot/tboot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-uCbJatmt1qYLuWdCATeCS4mNrpJ+UUBJa1rDgjE37Z0=";
+    hash = "sha256-X7AOOQ3Vyjhv6FlYTlWFf0PCDl/ABMADNIOlQzL+HyE=";
   };
 
   buildInputs = [
