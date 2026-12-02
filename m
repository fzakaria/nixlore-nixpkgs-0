From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xsdata: 26.10 -> 26.11.1
Date: Wed, 02 Dec 2026 17:15:04 +0000
Message-ID: <596714.patch.0bcc947eb5b9@nixpkgs.nixlore.dev>
In-Reply-To: <596714@nixpkgs.nixlore.dev>
References: <596714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596714/commits/0bcc947eb5b97fbbd9f5fb7b12a93ea0c5e98863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tefra/xsdata/compare/v26.10...v26.11.1

Changelog: https://github.com/tefra/xsdata/blob/v26.11.1/CHANGES.md
---
 pkgs/development/python-modules/xsdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
index 98bd1dcf00d8..1a15a3629831 100644
--- a/pkgs/development/python-modules/xsdata/default.nix
+++ b/pkgs/development/python-modules/xsdata/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "xsdata";
-  version = "26.10";
+  version = "26.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tefra";
     repo = "xsdata";
     tag = "v${version}";
-    hash = "sha256-FsmE7Jru4iCQjEREFK9N7+0Q6UkiEg9EwN2whbBsIAA=";
+    hash = "sha256-YkVh2/KiqL/fjYO/GZDQzO786Pgs9yFaij8b8VPlebQ=";
   };
 
   patches = [
