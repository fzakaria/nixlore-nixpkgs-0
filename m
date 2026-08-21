From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kamailio: 6.1.3 -> 6.1.6
Date: Fri, 21 Aug 2026 00:53:46 +0000
Message-ID: <554880.patch.c2639672f694@nixpkgs.nixlore.dev>
In-Reply-To: <554880@nixpkgs.nixlore.dev>
References: <554880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554880/commits/c2639672f69401f54d8108383b31d5c78f2839dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamailio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kamailio/package.nix b/pkgs/by-name/ka/kamailio/package.nix
index 53ad92fb524a..481e10f8acdf 100644
--- a/pkgs/by-name/ka/kamailio/package.nix
+++ b/pkgs/by-name/ka/kamailio/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kamailio";
-  version = "6.1.3";
+  version = "6.1.6";
 
   src = fetchurl {
     url = "https://www.kamailio.org/pub/kamailio/${finalAttrs.version}/src/kamailio-${finalAttrs.version}_src.tar.gz";
-    hash = "sha256-49s9IWb0TY892Q2wkGP3C1W77M4pWr1/McNNi53XlyE=";
+    hash = "sha256-OONrlCWvz/+/wUnYSA2RkfBBlIfyteA2mnt3tGEa6gU=";
   };
 
   buildInputs = [
