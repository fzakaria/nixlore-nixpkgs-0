From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.skyfield: 1.53 -> 1.54
Date: Tue, 20 Jan 2026 23:07:09 +0000
Message-ID: <482109.patch.9fbaacd1ac1b@nixpkgs.nixlore.dev>
In-Reply-To: <482109@nixpkgs.nixlore.dev>
References: <482109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482109/commits/9fbaacd1ac1bfa9d93bef8a2985e1cff50732f06
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skyfield/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/skyfield/default.nix b/pkgs/development/python-modules/skyfield/default.nix
index ad25d62fc9ba..941829ea8734 100644
--- a/pkgs/development/python-modules/skyfield/default.nix
+++ b/pkgs/development/python-modules/skyfield/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   certifi,
@@ -16,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "skyfield";
-  version = "1.53";
+  version = "1.54";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skyfielders";
     repo = "python-skyfield";
     rev = version;
-    hash = "sha256-CQe+ik6HciOUaRpFp8Cx6cOlOFzeVoMVJrk7+rdcQEo=";
+    hash = "sha256-oZEmc8BVqs3eSaqrjyR/wQu1WTLv4A0a/dpEZduCXqk=";
   };
 
   # Fix broken tests on "exotic" platforms.
