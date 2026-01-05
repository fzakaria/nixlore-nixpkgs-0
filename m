From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdfminer-six: 20251227 -> 20251230
Date: Mon, 05 Jan 2026 22:59:47 +0000
Message-ID: <477310.patch.cada6f6add4d@nixpkgs.nixlore.dev>
In-Reply-To: <477310@nixpkgs.nixlore.dev>
References: <477310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477310/commits/cada6f6add4d39c4f301694448f076abfe72484e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdfminer/pdfminer.six/compare/20251227...20251230

Changelog: https://github.com/pdfminer/pdfminer.six/blob/refs/tags/20251230/CHANGELOG.md
---
 pkgs/development/python-modules/pdfminer-six/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdfminer-six/default.nix b/pkgs/development/python-modules/pdfminer-six/default.nix
index 7cfcac144c7f..0676e645e4e8 100644
--- a/pkgs/development/python-modules/pdfminer-six/default.nix
+++ b/pkgs/development/python-modules/pdfminer-six/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pdfminer-six";
-  version = "20251227";
+  version = "20251230";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdfminer";
     repo = "pdfminer.six";
     tag = version;
-    hash = "sha256-O/9B04lLFNoqvvyGAFADuqzIGnthN50V1+PMAFt1ysc=";
+    hash = "sha256-//rcpcEn4lYYEkji2bo801AWj1ThEZPRuq1hNYYyVVk=";
   };
 
   build-system = [
