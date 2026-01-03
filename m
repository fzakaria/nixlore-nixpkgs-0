From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recode: 3.7.14 -> 3.7.15
Date: Sat, 03 Jan 2026 06:25:42 +0000
Message-ID: <476513.patch.cda8ed29f0ba@nixpkgs.nixlore.dev>
In-Reply-To: <476513@nixpkgs.nixlore.dev>
References: <476513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476513/commits/cda8ed29f0ba19538107d45b44dbe912b4b8958c
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recode/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/recode/package.nix b/pkgs/by-name/re/recode/package.nix
index 1e96a4b6e2ce..b58d5df8d0f6 100644
--- a/pkgs/by-name/re/recode/package.nix
+++ b/pkgs/by-name/re/recode/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   python3Packages,
+  perl,
   flex,
   texinfo,
   libiconv,
@@ -11,16 +12,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "recode";
-  version = "3.7.14";
+  version = "3.7.15";
 
   # Use official tarball, avoid need to bootstrap/generate build system
   src = fetchurl {
     url = "https://github.com/rrthomas/recode/releases/download/v${finalAttrs.version}/recode-${finalAttrs.version}.tar.gz";
-    hash = "sha256-eGqv1USFGisTsKN36sFQD4IM5iYVzMLmMLUB53Q7nzM=";
+    hash = "sha256-9ZBAf8UbrbNRlz/BMz7jMRHwXsg6j5VP2M8MXjBDmAY=";
   };
 
   nativeBuildInputs = [
     python3Packages.python
+    perl
     flex
     texinfo
     libiconv
