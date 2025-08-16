From: =?utf-8?q?Dimitrije_Radojevi=C4=87?= <me@dimitrije.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drbd-utils: 9.27.0 -> 9.32.0
Date: Sat, 16 Aug 2025 11:34:10 +0000
Message-ID: <434202.patch.2c3b7083f0b2@nixpkgs.nixlore.dev>
In-Reply-To: <434202@nixpkgs.nixlore.dev>
References: <434202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434202/commits/2c3b7083f0b2b3fc1018b4403644b4c095d57b62
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/drbd/utils.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/utils.nix b/pkgs/os-specific/linux/drbd/utils.nix
index ca1078e58322..9f382c785717 100644
--- a/pkgs/os-specific/linux/drbd/utils.nix
+++ b/pkgs/os-specific/linux/drbd/utils.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation rec {
   pname = "drbd";
-  version = "9.27.0";
+  version = "9.32.0";
 
   src = fetchurl {
     url = "https://pkg.linbit.com/downloads/drbd/utils/${pname}-utils-${version}.tar.gz";
-    sha256 = "1qwdrjrgas8z8vc6c85xcrqaczjwyqd61yig01n44wa5z0j3v4aq";
+    hash = "sha256-szOM7jSbXEZZ4p1P73W6tK9Put0+wOZar+cUiUNC6M0=";
   };
 
   nativeBuildInputs = [
