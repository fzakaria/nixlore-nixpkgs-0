From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii-data-importer: 2.3.8 -> 2.3.10
Date: Mon, 07 Dec 2026 03:26:37 +0000
Message-ID: <598573.patch.dd622727c940@nixpkgs.nixlore.dev>
In-Reply-To: <598573@nixpkgs.nixlore.dev>
References: <598573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598573/commits/dd622727c94013749efbb5276a6a007f6e36d092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23475370ef5f482dd4d17201f6c44a90e1d3ca57)
---
 pkgs/by-name/fi/firefly-iii-data-importer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
index ca0605a0bb52..0e755dee41d9 100644
--- a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
+++ b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
@@ -16,14 +16,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "firefly-iii-data-importer";
-  version = "2.3.8";
+  version = "2.3.10";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "firefly-iii";
     repo = "data-importer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DyAa+TknfMF5SROzH1977BvABwzD4NLMBv2BIHMgua8=";
+    hash = "sha256-bmg7ZAKMfngkFn781H8a6eXLG1fk3838vroL+EtxkV0=";
   };
 
   buildInputs = [ php ];
@@ -43,12 +43,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   composerStrictValidation = true;
   strictDeps = true;
 
-  vendorHash = "sha256-Q8L7FGaKMo0hHV4echjzR9XU7X8WO/Jk15o9u0XgA+U=";
+  vendorHash = "sha256-QEel5tn3PNi5BObFT+gN+eAg+7jIY7RKY763H2lDdOs=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-npm-deps";
-    hash = "sha256-bQmQGqBqww3i08b0sWGAdryd32X8iLGibwX8gElHUUc=";
+    hash = "sha256-zG9j+oI6AhyN1kJEmpm05qI0wua09pcSO6W9L4HrVjw=";
   };
 
   composerRepository = php.mkComposerRepository {
