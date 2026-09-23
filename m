From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recode: 3.7.15 -> 3.7.16
Date: Wed, 23 Sep 2026 22:43:26 +0000
Message-ID: <566343.patch.a016eca301df@nixpkgs.nixlore.dev>
In-Reply-To: <566343@nixpkgs.nixlore.dev>
References: <566343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566343/commits/a016eca301df62c132ed22ea98aafe119d2fde70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/recode/package.nix b/pkgs/by-name/re/recode/package.nix
index b58d5df8d0f6..515079944865 100644
--- a/pkgs/by-name/re/recode/package.nix
+++ b/pkgs/by-name/re/recode/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "recode";
-  version = "3.7.15";
+  version = "3.7.16";
 
   # Use official tarball, avoid need to bootstrap/generate build system
   src = fetchurl {
     url = "https://github.com/rrthomas/recode/releases/download/v${finalAttrs.version}/recode-${finalAttrs.version}.tar.gz";
-    hash = "sha256-9ZBAf8UbrbNRlz/BMz7jMRHwXsg6j5VP2M8MXjBDmAY=";
+    hash = "sha256-w9QH9U90uudjYDEgluLtRmIvAchuULCe9Fstk8j8/y0=";
   };
 
   nativeBuildInputs = [
