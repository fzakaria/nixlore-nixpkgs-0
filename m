From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.columnize: 0.3.11 -> 3.11"
Date: Fri, 14 Aug 2026 20:35:26 +0000
Message-ID: <552772.patch.9ef5ee81e440@nixpkgs.nixlore.dev>
In-Reply-To: <552772@nixpkgs.nixlore.dev>
References: <552772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552772/commits/9ef5ee81e440148b9f89c6f6cb74496819ead442
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4e45a027fd24b1eeed967221d99d990049f9a450.

see https://github.com/NixOS/nixpkgs/pull/470511
---
 pkgs/development/python-modules/columnize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/columnize/default.nix b/pkgs/development/python-modules/columnize/default.nix
index 063baae35f3f..60ea54eceb94 100644
--- a/pkgs/development/python-modules/columnize/default.nix
+++ b/pkgs/development/python-modules/columnize/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "columnize";
-  version = "3.11";
+  version = "0.3.11";
   pyproject = true;
 
   # 3.11 is the git tag for the 0.3.11 version
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "rocky";
     repo = "pycolumnize";
-    tag = version;
+    tag = "3.11";
     hash = "sha256-YJEIujoRpLvUM4H4CB1nEJaYStFOSVKIGzchnptlt7M=";
   };
 
