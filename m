From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.testscenarios: Drop setuptools dependency
Date: Sat, 08 Aug 2026 19:08:03 +0000
Message-ID: <550563.patch.2aaea52d1886@nixpkgs.nixlore.dev>
In-Reply-To: <550563@nixpkgs.nixlore.dev>
References: <550563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550563/commits/2aaea52d18868a8a20d272ac035fd618550b1752
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools isn't used, so drop it.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 95fc5507b78df8940ecc247bf780c9101045f34d)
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
