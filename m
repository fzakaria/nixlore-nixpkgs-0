From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-genai: 1.38.0 -> 1.39.1
Date: Fri, 26 Sep 2025 10:40:46 +0000
Message-ID: <446310.patch.4113c0166ce0@nixpkgs.nixlore.dev>
In-Reply-To: <446310@nixpkgs.nixlore.dev>
References: <446310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446310/commits/4113c0166ce0cf552f9d39e8dd06b3ac803ff22b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-genai/compare/v1.38.0...v1.39.1

Changelog: https://github.com/googleapis/python-genai/blob/v1.39.1/CHANGELOG.md
---
 pkgs/development/python-modules/google-genai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
index 39a9ee131d4a..f2e397f19326 100644
--- a/pkgs/development/python-modules/google-genai/default.nix
+++ b/pkgs/development/python-modules/google-genai/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "google-genai";
-  version = "1.38.0";
+  version = "1.39.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-genai";
     tag = "v${version}";
-    hash = "sha256-gJaLEpNKHl6n1MvQDIUW7ynsHYH2eEPGsYso5jSysNg=";
+    hash = "sha256-L1syWLFhPgsUOGBysfCfm+CQdEx78sfRm3FLbl1+3/I=";
   };
 
   build-system = [
