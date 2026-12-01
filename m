From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii-data-importer: 2.3.5 -> 2.3.8
Date: Tue, 01 Dec 2026 16:00:00 +0000
Message-ID: <596157.patch.6758de9980d6@nixpkgs.nixlore.dev>
In-Reply-To: <596157@nixpkgs.nixlore.dev>
References: <596157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596157/commits/6758de9980d64a4e6e6493833a3454409f906b41
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-iii-data-importer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
index 2f1c22a85c2e..ca0605a0bb52 100644
--- a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
+++ b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
@@ -16,14 +16,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "firefly-iii-data-importer";
-  version = "2.3.5";
+  version = "2.3.8";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "firefly-iii";
     repo = "data-importer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lXPuVuYxIIoDM1gcfdRcCvwUmD3+uArgan3wY4q1cMw=";
+    hash = "sha256-DyAa+TknfMF5SROzH1977BvABwzD4NLMBv2BIHMgua8=";
   };
 
   buildInputs = [ php ];
@@ -43,12 +43,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   composerStrictValidation = true;
   strictDeps = true;
 
-  vendorHash = "sha256-X440UAEKEGQUeywMr4zE1bW1Sdx9DAECyvUXDjJeljs=";
+  vendorHash = "sha256-Q8L7FGaKMo0hHV4echjzR9XU7X8WO/Jk15o9u0XgA+U=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-npm-deps";
-    hash = "sha256-45SItCuL1RO8kIZtYI/vt0wQyfQRBcb7nY5ECYEeybQ=";
+    hash = "sha256-bQmQGqBqww3i08b0sWGAdryd32X8iLGibwX8gElHUUc=";
   };
 
   composerRepository = php.mkComposerRepository {
