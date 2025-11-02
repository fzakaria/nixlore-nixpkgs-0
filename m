From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.badauth: 0.0.20 -> 0.1.4-unstable-2025-10-09
Date: Sun, 02 Nov 2025 20:56:52 +0000
Message-ID: <457902.patch.906721f29d5e@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/906721f29d5eaff1a71f32959972377a3de40a9e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badauth/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/badauth/default.nix b/pkgs/development/python-modules/badauth/default.nix
index 953aa624fbec..f0c426687f56 100644
--- a/pkgs/development/python-modules/badauth/default.nix
+++ b/pkgs/development/python-modules/badauth/default.nix
@@ -9,16 +9,16 @@
   unicrypto,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "badauth";
-  version = "0.0.20";
+  version = "0.1.4-unstable-2025-10-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "badauth";
-    tag = version;
-    hash = "sha256-NX6bvOxA4Y5KRPCIsI+o0cB4dFOXlV89iH7YqNDdaXE=";
+    rev = "86d6091470c98e1a5f6dc4b8749053189372bb53"; # no tag available
+    hash = "sha256-p7V5WkQ48b1IqCPwmJfbCiyqekfp9zW41J81JHyZNUQ=";
   };
 
   build-system = [ setuptools ];
@@ -38,7 +38,6 @@ buildPythonPackage rec {
   meta = {
     description = "Unified authentication library";
     homepage = "https://github.com/CravateRouge/badauth";
-    changelog = "https://github.com/CravateRouge/badauth/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
