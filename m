From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: 9.9.2 -> 9.11.0
Date: Tue, 01 Dec 2026 14:01:55 +0000
Message-ID: <596121.patch.71c8dc646be4@nixpkgs.nixlore.dev>
In-Reply-To: <596121@nixpkgs.nixlore.dev>
References: <596121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596121/commits/71c8dc646be4e220dbcb520b9b07bf33bc6d3082
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gotenberg/gotenberg/compare/v9.9.2...v9.11.0

Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v9.11.0
(cherry picked from commit 2d02ebb5d936eb7c93a86251af88387256b7fdd8)
---
 pkgs/by-name/go/gotenberg/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index a95b0b17b346..a301e6d9251e 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -17,18 +17,18 @@ let
 
   lok = buildGoModule (finalAttrs: {
     pname = "lok";
-    version = "0.0.7";
+    version = "0.0.8";
 
     src = fetchFromGitHub {
       owner = "gotenberg";
       repo = "lok";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-PE68kH2CQoZDiL1+nIucsdlrfp/YDyRA34xbfbpELaA=";
+      hash = "sha256-a4sn9W40ZCgbinovEKH/zKjw3AwbvXdR45FUxAu+Bwc=";
     };
 
     patches = [ ./lok-script-xlb-writable.patch ];
 
-    vendorHash = "sha256-t/vz/vbFS2B3L8igwbcSAddZ5pCHZvq/tiqUwLsvU3c=";
+    vendorHash = "sha256-lFHOhmkkcCuh8apZZURReuYhPPSasgpyifWLDPMXIOg=";
 
     buildInputs = [ libreoffice-unwrapped ];
 
@@ -44,7 +44,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gotenberg";
-  version = "9.9.2";
+  version = "9.11.0";
 
   outputs = [
     "out"
@@ -55,10 +55,10 @@ buildGoModule (finalAttrs: {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OqLnbLymIzvuPeNwPOX+kI4EpuesaClvV0EKrKsDcMs=";
+    hash = "sha256-+b+2peOhkS7pwfG5ZSXI/qUdvmBAQewtJqpYYFpPPcY=";
   };
 
-  vendorHash = "sha256-AvAiSB61otqcMLGhebnLhFU7N+Gb98Tatz0H58htw5w=";
+  vendorHash = "sha256-b1fDgU89ab5RXRsbu5gDJCXEcbri3VTa+91PDcYWfz4=";
 
   postPatch = ''
     # github.com/gotenberg/litho explicitly requires Go 1.27.3
