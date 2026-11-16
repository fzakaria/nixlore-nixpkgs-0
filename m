From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gams: 25.0.2 -> 54.7.0, use SRI hash format
Date: Mon, 16 Nov 2026 22:13:07 +0000
Message-ID: <589202.patch.bbcfa220d05f@nixpkgs.nixlore.dev>
In-Reply-To: <589202@nixpkgs.nixlore.dev>
References: <589202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589202/commits/bbcfa220d05fdd9c4e67c8a94c0bc0631d66607d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gams/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
index 9c4c9f976d2f..2ede57cfa086 100644
--- a/pkgs/tools/misc/gams/default.nix
+++ b/pkgs/tools/misc/gams/default.nix
@@ -9,11 +9,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "25.0.2";
+  version = "54.7.0";
   pname = "gams";
   src = fetchurl {
     url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${version}/linux/linux_x64_64_sfx.exe";
-    sha256 = "4f95389579f33ff7c2586838a2c19021aa0746279555cbb51aa6e0efd09bd297";
+    hash = "sha256-nLt8EdoLzlGCXD5nmFuxSSFKekFcjELCxjmgkZobS9I=";
   };
   unpackCmd = "unzip $src";
   nativeBuildInputs = [ unzip ];
