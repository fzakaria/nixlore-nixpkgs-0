From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoqt: 5.0 -> 5.1
Date: Tue, 20 Jan 2026 07:33:37 +0000
Message-ID: <481864.patch.7177b3f71ee1@nixpkgs.nixlore.dev>
In-Reply-To: <481864@nixpkgs.nixlore.dev>
References: <481864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481864/commits/7177b3f71ee12e16d0ec73e6bb37bc02fb3b1fcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoqt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/photoqt/package.nix b/pkgs/by-name/ph/photoqt/package.nix
index 15aee4d2062e..c2817a7e0a75 100644
--- a/pkgs/by-name/ph/photoqt/package.nix
+++ b/pkgs/by-name/ph/photoqt/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation rec {
   pname = "photoqt";
-  version = "5.0";
+  version = "5.1";
 
   src = fetchurl {
     url = "https://photoqt.org/downloads/source/photoqt-${version}.tar.gz";
-    hash = "sha256-BSe95dwzBCVp5jHIX6xh9BZ4OgPl88YUxt0iTSTnx18=";
+    hash = "sha256-GQT0JDuhrtQh9u5R2DBIlYWEHsSJ8cvDp3+0s6I0iHY=";
   };
 
   nativeBuildInputs = [
