From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.html2pdf4doc: 0.0.33 -> 0.0.35
Date: Sat, 14 Nov 2026 03:19:50 +0000
Message-ID: <587944.patch.4d1ed2c81a7c@nixpkgs.nixlore.dev>
In-Reply-To: <587944@nixpkgs.nixlore.dev>
References: <587944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587944/commits/4d1ed2c81a7c287c0aa4549ed57ce593c87d605a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/strictdoc-project/html2pdf4doc_python/compare/0.0.33...0.0.35

Changelog: https://github.com/strictdoc-project/html2pdf4doc_python/releases/tag/0.0.35
---
 pkgs/development/python-modules/html2pdf4doc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
index 6c77b0bc50f9..dcf997e63e3a 100644
--- a/pkgs/development/python-modules/html2pdf4doc/default.nix
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "html2pdf4doc";
-  version = "0.0.33";
+  version = "0.0.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "html2pdf4doc_python";
     tag = version;
-    hash = "sha256-d5Y1llC7Yb1Vw2tvxAhgIw7wk18mFJ+sm8Rrr+UwxUI=";
+    hash = "sha256-xq2j39OyBoQPQGpMn7xQiRGq8sBkrqqL8mCjEzSdLAA=";
   };
 
   build-system = [
