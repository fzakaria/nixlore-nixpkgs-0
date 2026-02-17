From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycountry: 24.6.1 -> 26.2.16
Date: Tue, 17 Feb 2026 06:23:36 +0000
Message-ID: <491301.patch.3fe931c625bf@nixpkgs.nixlore.dev>
In-Reply-To: <491301@nixpkgs.nixlore.dev>
References: <491301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491301/commits/3fe931c625bff76cddb576606fea1e5f403868ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pycountry/pycountry/compare/24.6.1...26.2.16

Changelog: https://github.com/pycountry/pycountry/blob/26.2.16/HISTORY.txt
---
 pkgs/development/python-modules/pycountry/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycountry/default.nix b/pkgs/development/python-modules/pycountry/default.nix
index 68434ed073e7..8a8d2edf009a 100644
--- a/pkgs/development/python-modules/pycountry/default.nix
+++ b/pkgs/development/python-modules/pycountry/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pycountry";
-  version = "24.6.1";
+  version = "26.2.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pycountry";
     repo = "pycountry";
     tag = version;
-    hash = "sha256-4YVPh6OGWguqO9Ortv+vAejxx7WLs4u0SVLv8JlKSWM=";
+    hash = "sha256-VmPCQszEaDNsSnMfAo5xyDZySJcC4TiWZrmQMfebKKQ=";
   };
 
   postPatch = ''
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/pycountry/pycountry";
-    changelog = "https://github.com/pycountry/pycountry/blob/${src.rev}/HISTORY.txt";
+    changelog = "https://github.com/pycountry/pycountry/blob/${src.tag}/HISTORY.txt";
     description = "ISO country, subdivision, language, currency and script definitions and their translations";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
