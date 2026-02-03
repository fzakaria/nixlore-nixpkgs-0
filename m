From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslmate: 1.9.1 -> 1.10.0
Date: Tue, 03 Feb 2026 12:39:36 +0000
Message-ID: <486550.patch.4c595747d343@nixpkgs.nixlore.dev>
In-Reply-To: <486550@nixpkgs.nixlore.dev>
References: <486550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486550/commits/4c595747d34333dd7340c7eb548f9529bb13d5e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslmate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sslmate/package.nix b/pkgs/by-name/ss/sslmate/package.nix
index 00b2e0714e2b..2d20853d8cc6 100644
--- a/pkgs/by-name/ss/sslmate/package.nix
+++ b/pkgs/by-name/ss/sslmate/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sslmate";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchurl {
     url = "https://packages.sslmate.com/other/sslmate-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-F5szGn1cbw7R3lHMocM7as1RS/uaBqKCsvOxA+rXDOc=";
+    sha256 = "sha256-yjeK/CjFSjjymriVb41AWy0SSJ5mwPp6T+asyHaeX5E=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
