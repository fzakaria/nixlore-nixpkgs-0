From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfding: 1.12.0 -> 1.13.0
Date: Thu, 20 Aug 2026 12:17:26 +0000
Message-ID: <554681.patch.24f1048cc2a0@nixpkgs.nixlore.dev>
In-Reply-To: <554681@nixpkgs.nixlore.dev>
References: <554681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554681/commits/24f1048cc2a0dca1d85c0a0345ff7836fefa2e69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mrmn2/PdfDing/compare/v1.12.0...v1.13.0
Changelog: https://github.com/mrmn2/PdfDing/releases/tag/v1.13.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 0f212d0be62cb59d93dcbba54cf87b957700470d)
---
 pkgs/by-name/pd/pdfding/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index c2b7ad980447..cd5b20132125 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -12,12 +12,12 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "pdfding";
-  version = "1.12.0";
+  version = "1.13.0";
   src = fetchFromGitHub {
     owner = "mrmn2";
     repo = "PdfDing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LcZa9BxP99lI7Hqt3seyBeFNn4oLtR31yjq3Ap/IwUE=";
+    hash = "sha256-HMoCmPlT40o6oitUw/X582dXie/5iglpnXQs4VEbp1g=";
   };
   pyproject = true;
 
@@ -139,6 +139,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
     "django-allauth"
     "gunicorn"
     "huey"
+    "markdown"
     "nh3"
     "psycopg2-binary"
     "pypdf"
