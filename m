From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idevicerestore: 1.0.0-unstable-2025-10-02 -> 1.0.0-unstable-2026-07-26
Date: Sat, 04 Jul 2026 14:21:03 +0000
Message-ID: <538392.patch.5e0dceb97a07@nixpkgs.nixlore.dev>
In-Reply-To: <538392@nixpkgs.nixlore.dev>
References: <538392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538392/commits/5e0dceb97a07b2d38f83babbdbde694433091217
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

 - 45145e9 restore: Add support for restoring macOS 27 IPSWs via DFU
 - 405fcd1 asr: Increase timeouts for slow devices
 - 6163635 logger: fix crash and undefined behavior in logger_dump_hex with zero-length buffers
 - 74e3bd9 endianness.h: Default to little endian
 - a499b62 configure: Bump libimobiledevice and libirecovery version requirements

(cherry picked from commit 108b0263ca953a4d7763f8cbb34b3f0aaf6e4c23)
---
 pkgs/by-name/id/idevicerestore/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/idevicerestore/package.nix b/pkgs/by-name/id/idevicerestore/package.nix
index 5b1bad477867..1bf831259ba6 100644
--- a/pkgs/by-name/id/idevicerestore/package.nix
+++ b/pkgs/by-name/id/idevicerestore/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "idevicerestore";
-  version = "1.0.0-unstable-2025-10-02";
+  version = "1.0.0-unstable-2026-07-26";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "idevicerestore";
-    rev = "f4d0f7e83105cc362527566315abee07b0840848";
-    hash = "sha256-fqTVAHTxamk2lIllr7ZNHOJ1YTJHM4JpVQylMV33CJI=";
+    rev = "45145e9fdc8458022c61a4b87bd029b866d5bcdc";
+    hash = "sha256-0W0DEnO8eZx2G3JKjp7SilLH8vmpfkiJxrwkudyf5rM=";
   };
 
   nativeBuildInputs = [
