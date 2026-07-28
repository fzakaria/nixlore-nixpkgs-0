From: "Fabian Beu" <5528922-Darks1de@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.stamina: Remove unnecessary dependency (fixes #510477)
Date: Tue, 28 Jul 2026 21:47:07 +0000
Message-ID: <546838.patch.6e581219e5ec@nixpkgs.nixlore.dev>
In-Reply-To: <546838@nixpkgs.nixlore.dev>
References: <546838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546838/commits/6e581219e5ecebfa23eb6c586893a260eb541571
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stamina/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
index bb2dfa8b4cd8..689e8fec4b0c 100644
--- a/pkgs/development/python-modules/stamina/default.nix
+++ b/pkgs/development/python-modules/stamina/default.nix
@@ -9,7 +9,6 @@
   hatchling,
   pytestCheckHook,
   tenacity,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -32,7 +31,6 @@ buildPythonPackage rec {
 
   dependencies = [
     tenacity
-    typing-extensions
   ];
 
   nativeCheckInputs = [
