From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.stamina: add dirty-equals
Date: Wed, 03 Sep 2025 11:57:11 +0000
Message-ID: <439826.patch.f770ec992783@nixpkgs.nixlore.dev>
In-Reply-To: <439826@nixpkgs.nixlore.dev>
References: <439826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439826/commits/f770ec992783539fdf0c77f4c91ec93982bfcc54
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stamina/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
index 7b764abe8bcb..e05ab044df99 100644
--- a/pkgs/development/python-modules/stamina/default.nix
+++ b/pkgs/development/python-modules/stamina/default.nix
@@ -7,6 +7,7 @@
   hatch-vcs,
   hatchling,
 
+  dirty-equals,
   tenacity,
   typing-extensions,
 
@@ -40,6 +41,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "stamina" ];
 
   nativeCheckInputs = [
+    dirty-equals
     pytestCheckHook
     anyio
   ];
