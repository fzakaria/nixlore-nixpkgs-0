From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-genai: 1.67.0 -> 1.74.0
Date: Sat, 02 May 2026 18:50:58 +0000
Message-ID: <515940.patch.fcd13c6d2d75@nixpkgs.nixlore.dev>
In-Reply-To: <515940@nixpkgs.nixlore.dev>
References: <515940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515940/commits/fcd13c6d2d75db3b3e387156e25b2ccd2098abbb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-genai/compare/v1.67.0...v1.74.0

Changelog: https://github.com/googleapis/python-genai/blob/v1.74.0/CHANGELOG.md
---
 pkgs/development/python-modules/google-genai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
index 4935f15b8777..704e2bce1616 100644
--- a/pkgs/development/python-modules/google-genai/default.nix
+++ b/pkgs/development/python-modules/google-genai/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "google-genai";
-  version = "1.67.0";
+  version = "1.74.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-genai";
     tag = "v${version}";
-    hash = "sha256-1ewVg271kooPkCEtmDm1HHnJY3MkomrXKp1dK9J0RXI=";
+    hash = "sha256-t7Xogjaf2QohY3Pbw+INi5b6ZzPjwr777LmOrdkm94k=";
   };
 
   build-system = [
