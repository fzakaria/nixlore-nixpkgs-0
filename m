From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfding: 1.15.0 -> 1.15.1
Date: Fri, 04 Dec 2026 20:57:01 +0000
Message-ID: <597650.patch.52320dd78452@nixpkgs.nixlore.dev>
In-Reply-To: <597650@nixpkgs.nixlore.dev>
References: <597650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597650/commits/52320dd784527b26b5e8ad10ee7f12a592516dd6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e97d6cafc5522390b5cf95f8d837a0d4bf27558a)
---
 pkgs/by-name/pd/pdfding/frontend.nix | 2 +-
 pkgs/by-name/pd/pdfding/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
index 8bb0b0c768cd..13462d29dab9 100644
--- a/pkgs/by-name/pd/pdfding/frontend.nix
+++ b/pkgs/by-name/pd/pdfding/frontend.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "pdfding-${finalAttrs.version}-npm-deps";
-    hash = "sha256-UMRr+G2E0fZtEq23BrJaewRxA+T8M16KJzt1SyL4f88=";
+    hash = "sha256-jd8qjwoh5IXtdeoJQbEHoBL15650oj90l9uwi2mUy50=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 15f067ca8fb1..bb0b13fd0582 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -12,12 +12,12 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "pdfding";
-  version = "1.15.0";
+  version = "1.15.1";
   src = fetchFromCodeberg {
     owner = "mrmn";
     repo = "PdfDing";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7sviMLShkFumWJbwx8soADPl4lteAuE+OJozc4nD9Pw=";
+    hash = "sha256-o0L74PdnvDue2ak33a0MEhNRFIpLW4QI1sno9krXpF4=";
   };
   pyproject = true;
 
