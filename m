From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.testscenarios: Drop setuptools dependency
Date: Wed, 05 Aug 2026 17:48:19 +0000
Message-ID: <549608.patch.95fc5507b78d@nixpkgs.nixlore.dev>
In-Reply-To: <549608@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608/commits/95fc5507b78df8940ecc247bf780c9101045f34d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools isn't used, so drop it.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/python-modules/testscenarios/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/testscenarios/default.nix b/pkgs/development/python-modules/testscenarios/default.nix
index 1daf777f6ede..7cc142fd2344 100644
--- a/pkgs/development/python-modules/testscenarios/default.nix
+++ b/pkgs/development/python-modules/testscenarios/default.nix
@@ -5,7 +5,6 @@
 
   # build-system
   pbr,
-  setuptools,
 
   # dependencies
   testtools,
@@ -32,7 +31,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     pbr
-    setuptools
   ];
 
   propagatedBuildInputs = [
