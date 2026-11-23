From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcurse: 4.9.0 -> 4.9.1
Date: Mon, 23 Nov 2026 06:33:18 +0000
Message-ID: <591986.patch.5387238eff9f@nixpkgs.nixlore.dev>
In-Reply-To: <591986@nixpkgs.nixlore.dev>
References: <591986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591986/commits/5387238eff9f5bcd99804b14b87c2a33d79309b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcurse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calcurse/package.nix b/pkgs/by-name/ca/calcurse/package.nix
index b61cc46515de..c7d27484047e 100644
--- a/pkgs/by-name/ca/calcurse/package.nix
+++ b/pkgs/by-name/ca/calcurse/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calcurse";
-  version = "4.9.0";
+  version = "4.9.1";
 
   src = fetchurl {
     url = "https://calcurse.org/files/calcurse-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jUw2yGjMN9UN7LSUI1SDIEiOZGk9AVJ6Jy0cL7CvqOY=";
+    hash = "sha256-ER9YQT5i1H5u2lgH9jtYmitFjkvzyA8Vbe0BB5V6pnU=";
   };
 
   buildInputs = [
