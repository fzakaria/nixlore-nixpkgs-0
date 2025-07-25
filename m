From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] alsa-utils: 1.2.13 -> 1.2.14
Date: Fri, 25 Jul 2025 12:49:45 +0000
Message-ID: <428312.patch.851540a931f1@nixpkgs.nixlore.dev>
In-Reply-To: <428312@nixpkgs.nixlore.dev>
References: <428312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428312/commits/851540a931f1ee8f040453e227aa6bc81f92ffbb
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-utils/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index bb74bae58029..46c24bd3b3ba 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -7,6 +7,7 @@
   alsa-plugins,
   gettext,
   makeWrapper,
+  pkg-config,
   ncurses,
   libsamplerate,
   pciutils,
@@ -30,16 +31,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "alsa-utils";
-  version = "1.2.13";
+  version = "1.2.14";
 
   src = fetchurl {
     url = "mirror://alsa/utils/alsa-utils-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-FwKmsc35uj6ZbsvB3c+RceaAj1lh1QPQ8n6A7hYvHao=";
+    hash = "sha256-B5THTTP+2UPnxQYJwTCJ5AkxK2xAPWromE/EKcCWB0E=";
   };
 
   nativeBuildInputs = [
     gettext
     makeWrapper
+    pkg-config
   ];
   buildInputs = [
     alsa-lib
