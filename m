From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] soapybladerf: 0.4.2 -> 0.4.3
Date: Sat, 31 Oct 2026 12:31:32 +0000
Message-ID: <581390.patch.73202c80993f@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/73202c80993f37a2628841b9c817eb2af2b17a2c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapybladerf/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/so/soapybladerf/package.nix b/pkgs/by-name/so/soapybladerf/package.nix
index 5d6240eed692..904c270956ad 100644
--- a/pkgs/by-name/so/soapybladerf/package.nix
+++ b/pkgs/by-name/so/soapybladerf/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   libbladeRF,
@@ -11,22 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapybladerf";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyBladeRF";
     tag = "soapy-bladerf-${finalAttrs.version}";
-    hash = "sha256-lhTiu+iCdlLTY5ceND+F8HzKf2K9afuTi3cme6nGEMo=";
+    hash = "sha256-kKt13/jMjb+CKmopasNFIMEgS+jOR2vB+OU5BFp10wc=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pothosware/SoapyBladeRF/commit/f141b61624f24a56aa3bdf7b0cc61c9fa65c26a3.patch";
-      hash = "sha256-szqHbSAHiK0F83bxYnrblEBi/U7tpD0AXotYV1eTFxU=";
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
