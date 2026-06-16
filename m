From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.archspec: remove erroned attribute
Date: Tue, 16 Jun 2026 20:18:06 +0000
Message-ID: <532449.patch.887dddbb10fd@nixpkgs.nixlore.dev>
In-Reply-To: <532449@nixpkgs.nixlore.dev>
References: <532449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532449/commits/887dddbb10fdd5379c12d39f42a9d1698de34985
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/archspec/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/archspec/default.nix b/pkgs/development/python-modules/archspec/default.nix
index 55a192f01c09..f12992324371 100644
--- a/pkgs/development/python-modules/archspec/default.nix
+++ b/pkgs/development/python-modules/archspec/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  click,
   fetchFromGitHub,
   jsonschema,
   poetry-core,
@@ -23,8 +22,6 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependecies = [ click ];
-
   nativeCheckInputs = [
     pytestCheckHook
     jsonschema
