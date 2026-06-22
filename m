From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfding: 1.8.0 -> 1.9.0
Date: Mon, 22 Jun 2026 08:20:23 +0000
Message-ID: <534176.patch.711bbd08f40c@nixpkgs.nixlore.dev>
In-Reply-To: <534176@nixpkgs.nixlore.dev>
References: <534176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534176/commits/711bbd08f40cdff4032c7d58dd48bfdad3e60c59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mrmn2/PdfDing/releases/tag/v1.9.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit c41121df426d389447529131f731042ab62b5cc0)
---
 pkgs/by-name/pd/pdfding/frontend.nix | 1 -
 pkgs/by-name/pd/pdfding/package.nix  | 5 ++---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
index 63ef34ace23c..2f561bf59dd6 100644
--- a/pkgs/by-name/pd/pdfding/frontend.nix
+++ b/pkgs/by-name/pd/pdfding/frontend.nix
@@ -2,7 +2,6 @@
   stdenv,
   fetchNpmDeps,
   fetchzip,
-  fetchFromGitHub,
   npmHooks,
 
   tailwindcss_4,
diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index 8529f23bd20e..76dbeefde5a5 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -12,12 +12,12 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "pdfding";
-  version = "1.8.0";
+  version = "1.9.0";
   src = fetchFromGitHub {
     owner = "mrmn2";
     repo = "PdfDing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ITOsKABToGMJDdCiWH3+nTuuTW5ZuMXcQYv0QyMb19I=";
+    hash = "sha256-r3hO92iriQ/0KDl+D/0j5RoneTTCDmt8m4e7ugzyOPs=";
   };
   pyproject = true;
 
@@ -132,7 +132,6 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
-    "django-allauth"
     "gunicorn"
     "huey"
     "nh3"
