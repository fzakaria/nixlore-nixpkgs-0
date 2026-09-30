From: "Frank Lanitz" <frank@frank.uvena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: 5.10.2 -> 5.10.3
Date: Wed, 30 Sep 2026 15:35:52 +0000
Message-ID: <568706.patch.8111a213f136@nixpkgs.nixlore.dev>
In-Reply-To: <568706@nixpkgs.nixlore.dev>
References: <568706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568706/commits/8111a213f136b8841601653580bbcb0d14de7f6f
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebank/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
index e7026b74bd4a..0bf01566143f 100644
--- a/pkgs/by-name/ho/homebank/package.nix
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -13,10 +13,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "homebank";
-  version = "5.10.2";
+  version = "5.10.3";
   src = fetchurl {
     url = "https://www.gethomebank.org/public/sources/homebank-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8L6v4H6iIVXI+OJneY1usF1uAV1WYLlvs0/eylprxMc=";
+    hash = "sha256-lZe08w/6cf7+SWE/q70VE3JashGF/zJ3Fs72J0mZIn0=";
   };
 
   nativeBuildInputs = [
