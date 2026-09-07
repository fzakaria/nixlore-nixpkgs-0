From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idevicerestore: 1.0.0-unstable-2026-07-26 -> 1.0.0-unstable-2026-09-07
Date: Mon, 07 Sep 2026 14:35:41 +0000
Message-ID: <560906.patch.4e8bc8a00f0c@nixpkgs.nixlore.dev>
In-Reply-To: <560906@nixpkgs.nixlore.dev>
References: <560906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560906/commits/4e8bc8a00f0c2c543cc155d9334218abdcbbab03
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes restore of devices with the Apple WiFi chip
---
 pkgs/by-name/id/idevicerestore/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/idevicerestore/package.nix b/pkgs/by-name/id/idevicerestore/package.nix
index 63a5154bfd86..c902a77b9b51 100644
--- a/pkgs/by-name/id/idevicerestore/package.nix
+++ b/pkgs/by-name/id/idevicerestore/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "idevicerestore";
-  version = "1.0.0-unstable-2026-07-26";
+  version = "1.0.0-unstable-2026-09-07";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "idevicerestore";
-    rev = "45145e9fdc8458022c61a4b87bd029b866d5bcdc";
-    hash = "sha256-0W0DEnO8eZx2G3JKjp7SilLH8vmpfkiJxrwkudyf5rM=";
+    rev = "60192e97f87d1bbab5c493684e0a245b0966363f";
+    hash = "sha256-RLXyjEBO1RzDQGLI9c9wyD/MSIgMVfaPsfQ+NVaXzCI=";
   };
 
   nativeBuildInputs = [
