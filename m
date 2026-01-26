From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjpeg_original: 9f -> 10
Date: Mon, 26 Jan 2026 00:38:25 +0000
Message-ID: <483822.patch.47afceee11a4@nixpkgs.nixlore.dev>
In-Reply-To: <483822@nixpkgs.nixlore.dev>
References: <483822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483822/commits/47afceee11a4ca844b7cc6ae66ff2301004c5ae3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjpeg_original/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libjpeg_original/package.nix b/pkgs/by-name/li/libjpeg_original/package.nix
index ce73a5955354..32f6ca87bb64 100644
--- a/pkgs/by-name/li/libjpeg_original/package.nix
+++ b/pkgs/by-name/li/libjpeg_original/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjpeg";
-  version = "9f";
+  version = "10";
 
   src = fetchurl {
     url = "http://www.ijg.org/files/jpegsrc.v${finalAttrs.version}.tar.gz";
-    hash = "sha256-BHBcEQyyRpyqeftx+6PXv4NJFHBulkGkWJSFwfgyVls=";
+    hash = "sha256-i56qEyQmkOvQPhcoqx7fl6gaeO1ug2JNSTZV8xrJWrU=";
   };
 
   configureFlags = lib.optional static "--enable-static --disable-shared";
