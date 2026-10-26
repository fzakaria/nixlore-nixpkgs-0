From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asnmap: 1.1.1 -> 1.2.0
Date: Mon, 26 Oct 2026 13:59:51 +0000
Message-ID: <579233.patch.52f6f9d2810a@nixpkgs.nixlore.dev>
In-Reply-To: <579233@nixpkgs.nixlore.dev>
References: <579233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579233/commits/52f6f9d2810a70abbd23cb282efc708c361db702
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/asnmap/compare/v1.1.1...v1.2.0

Changelog: https://github.com/projectdiscovery/asnmap/releases/tag/v1.2.0
---
 pkgs/by-name/as/asnmap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asnmap/package.nix b/pkgs/by-name/as/asnmap/package.nix
index 732dfe37c051..814666e4a008 100644
--- a/pkgs/by-name/as/asnmap/package.nix
+++ b/pkgs/by-name/as/asnmap/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "asnmap";
-  version = "1.1.1";
+  version = "1.2.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "asnmap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dGSWUuM4Zcz9QYjYaHur3RYryxe1wJycx/wUL5yqCpM=";
+    hash = "sha256-4ra7Ex8ri5iRS+nBtCtFqsgaOxVaVPDIPFibom/aYqQ=";
   };
 
-  vendorHash = "sha256-bSpMYQvrlR9T06dYF8gaTZmMAp6Gnb2cfsYCUes7i2s=";
+  vendorHash = "sha256-rSBznMd4lyXb1m06CCEMJdsmWWXY8ZxW1wTOugl9M18=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
