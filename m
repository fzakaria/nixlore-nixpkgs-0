From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjpeg_original: 9f -> 10
Date: Sun, 01 Feb 2026 01:53:25 +0000
Message-ID: <485806.patch.216073f31292@nixpkgs.nixlore.dev>
In-Reply-To: <485806@nixpkgs.nixlore.dev>
References: <485806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485806/commits/216073f312921f777b0cc557fee6b9b7923ef3c4
X-GitHub-Login: Sigmanificient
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
