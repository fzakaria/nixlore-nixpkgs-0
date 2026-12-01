From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sauce-connect: Update meta attributes and drop unused zlib input
Date: Tue, 01 Dec 2026 16:34:16 +0000
Message-ID: <596170.patch.f25b5c8bd264@nixpkgs.nixlore.dev>
In-Reply-To: <596170@nixpkgs.nixlore.dev>
References: <596170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596170/commits/f25b5c8bd264dd051a3cedbf8704da1e03045b22
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sauce-connect/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sauce-connect/package.nix b/pkgs/by-name/sa/sauce-connect/package.nix
index 3f03feaccfe6..caa9fbb5a09b 100644
--- a/pkgs/by-name/sa/sauce-connect/package.nix
+++ b/pkgs/by-name/sa/sauce-connect/package.nix
@@ -2,11 +2,9 @@
   stdenv,
   lib,
   fetchurl,
-  zlib,
   unzip,
   installShellFiles,
 }:
-
 stdenv.mkDerivation rec {
   pname = "sauce-connect";
   version = "5.5.7";
@@ -70,7 +68,8 @@ stdenv.mkDerivation rec {
     description = "Secure tunneling app for executing tests securely when testing behind firewalls";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    homepage = "https://docs.saucelabs.com/reference/sauce-connect/";
+    homepage = "https://docs.saucelabs.com/secure-connections/sauce-connect-5/";
+    changelog = "https://changelog.saucelabs.com/en";
     maintainers = [ ];
     platforms = builtins.attrNames passthru.sources;
   };
