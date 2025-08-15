From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.python-snoo: 0.7.0 -> 0.8.3
Date: Fri, 15 Aug 2025 21:16:03 +0000
Message-ID: <434078.patch.4a40a27bad98@nixpkgs.nixlore.dev>
In-Reply-To: <434078@nixpkgs.nixlore.dev>
References: <434078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434078/commits/4a40a27bad98cadf9e887222d36911d79885bdcf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Lash-L/python-snoo/blob/v0.8.3/CHANGELOG.md
---
 pkgs/development/python-modules/python-snoo/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-snoo/default.nix b/pkgs/development/python-modules/python-snoo/default.nix
index 73fc64965117..25b5be31d08e 100644
--- a/pkgs/development/python-modules/python-snoo/default.nix
+++ b/pkgs/development/python-modules/python-snoo/default.nix
@@ -4,20 +4,21 @@
   fetchFromGitHub,
   poetry-core,
   aiohttp,
+  aiomqtt,
   freenub,
   mashumaro,
 }:
 
 buildPythonPackage rec {
   pname = "python-snoo";
-  version = "0.7.0";
+  version = "0.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lash-L";
     repo = "python-snoo";
     tag = "v${version}";
-    hash = "sha256-AHCQeajCUCDjLmlbSrVmp2C9NB2naXsYAe6mCbWQfmQ=";
+    hash = "sha256-V+abmzQhzbRY+aJDThV+qXExNLKiahwxVR8WnXEP1vc=";
   };
 
   postPatch = ''
@@ -29,6 +30,7 @@ buildPythonPackage rec {
 
   dependencies = [
     aiohttp
+    aiomqtt
     freenub
     mashumaro
   ];
