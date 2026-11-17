From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapybladerf: 0.4.3 -> 0.4.4
Date: Tue, 17 Nov 2026 13:33:18 +0000
Message-ID: <589515.patch.eb504f243023@nixpkgs.nixlore.dev>
In-Reply-To: <589515@nixpkgs.nixlore.dev>
References: <589515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589515/commits/eb504f2430233b11f7b38ec24aa110920388f23b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapybladerf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapybladerf/package.nix b/pkgs/by-name/so/soapybladerf/package.nix
index 904c270956ad..04d6b5bce1ec 100644
--- a/pkgs/by-name/so/soapybladerf/package.nix
+++ b/pkgs/by-name/so/soapybladerf/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapybladerf";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyBladeRF";
     tag = "soapy-bladerf-${finalAttrs.version}";
-    hash = "sha256-kKt13/jMjb+CKmopasNFIMEgS+jOR2vB+OU5BFp10wc=";
+    hash = "sha256-+7udRpQ3mdNiXlfzqc50p/fcjBvFcEYLRXCpDDYVmXs=";
   };
 
   strictDeps = true;
