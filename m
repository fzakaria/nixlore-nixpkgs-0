From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcurse: 4.8.2 -> 4.9.0
Date: Wed, 11 Nov 2026 01:45:24 +0000
Message-ID: <586517.patch.93fbde495387@nixpkgs.nixlore.dev>
In-Reply-To: <586517@nixpkgs.nixlore.dev>
References: <586517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586517/commits/93fbde4953871f1e7e156368f6c0b16f2894a173
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcurse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calcurse/package.nix b/pkgs/by-name/ca/calcurse/package.nix
index 56c6daaf6f98..b61cc46515de 100644
--- a/pkgs/by-name/ca/calcurse/package.nix
+++ b/pkgs/by-name/ca/calcurse/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calcurse";
-  version = "4.8.2";
+  version = "4.9.0";
 
   src = fetchurl {
     url = "https://calcurse.org/files/calcurse-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hJuoUsfze2dyNlywxCqUzeD+de+6kTY+lqDn73l7pWU=";
+    hash = "sha256-jUw2yGjMN9UN7LSUI1SDIEiOZGk9AVJ6Jy0cL7CvqOY=";
   };
 
   buildInputs = [
