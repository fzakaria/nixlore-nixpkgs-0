From: "Vladislav Glagolev" <glagol15@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocenaudio: 3.22.2 -> 3.22.3
Date: Tue, 24 Nov 2026 06:10:42 +0000
Message-ID: <592439.patch.367b177739fa@nixpkgs.nixlore.dev>
In-Reply-To: <592439@nixpkgs.nixlore.dev>
References: <592439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592439/commits/367b177739fad73b317c92cb501ba88bfa8ca0d6
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index e6ed75f114b6..4bda4ece85a6 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocenaudio";
-  version = "3.22.2";
+  version = "3.22.3";
 
   src = fetchurl {
     name = "ocenaudio.deb";
     url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
-    hash = "sha256-/iMkScPmqlUNV3ddhEK/LonHd66kOK5NqOVxtoQhiRk=";
+    hash = "sha256-ZG8g5Me4PCCjpdKD5JdtWfCdaRmC92HVo43TCMSmquQ=";
   };
 
   autoPatchelfIgnoreMissingDeps = [
