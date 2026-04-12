From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kamailio: 6.0.5 -> 6.0.6
Date: Sun, 12 Apr 2026 20:54:11 +0000
Message-ID: <509376.patch.463fb18f8d32@nixpkgs.nixlore.dev>
In-Reply-To: <509376@nixpkgs.nixlore.dev>
References: <509376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509376/commits/463fb18f8d321b747e93726e25e0fe9f9f937452
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/508237 / CVE-2026-39863

https://github.com/kamailio/kamailio/releases/tag/6.0.6

Not-cherry-picked-because: unstable will be bumped to 6.1.x
---
 pkgs/by-name/ka/kamailio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kamailio/package.nix b/pkgs/by-name/ka/kamailio/package.nix
index 5b6364a8fbf8..037a2e20b1e7 100644
--- a/pkgs/by-name/ka/kamailio/package.nix
+++ b/pkgs/by-name/ka/kamailio/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kamailio";
-  version = "6.0.5";
+  version = "6.0.6";
 
   src = fetchurl {
     url = "https://www.kamailio.org/pub/kamailio/${finalAttrs.version}/src/kamailio-${finalAttrs.version}_src.tar.gz";
-    hash = "sha256-LEpl8MTkNULs0EJCO2/IKe4Vqwmlauf0QbdCfWvOGzA=";
+    hash = "sha256-MuQpDGgTydAomr6ewt6ROOEuA4EXkhin/tN0rYE+zEg=";
   };
 
   buildInputs = [
