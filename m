From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] soapyhackrf: 0.3.4 -> 0.3.6
Date: Sat, 31 Oct 2026 12:31:37 +0000
Message-ID: <581390.patch.bb6b490c909b@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/bb6b490c909bfd3a7e3b7224abea455aaaf6d815
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyhackrf/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/so/soapyhackrf/package.nix b/pkgs/by-name/so/soapyhackrf/package.nix
index e7debd0ade85..9170639c80d6 100644
--- a/pkgs/by-name/so/soapyhackrf/package.nix
+++ b/pkgs/by-name/so/soapyhackrf/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   hackrf,
@@ -11,22 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyhackrf";
-  version = "0.3.4";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyHackRF";
     tag = "soapy-hackrf-${finalAttrs.version}";
-    hash = "sha256-fzPYHJAPX8FkFxPXpLlUagTd/NoamRX0YnxHwkbV1nI=";
+    hash = "sha256-5Cr46rfDczfUV1yLivxBYl90mqnzdHrxZZaIzuabFAE=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pothosware/SoapyHackRF/commit/143ff5e7e0f786e341df8846c04e8273c5183c26.patch";
-      hash = "sha256-8tMN6uEWUt1sUC45kBM6WHXDd/oTFyo6u+NpVPg+z5Q=";
-    })
-  ];
-
   strictDeps = true;
   __structuredAttrs = true;
 
