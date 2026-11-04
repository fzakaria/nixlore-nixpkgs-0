From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zinvolt: 1.1.0 -> 1.1.1
Date: Wed, 04 Nov 2026 22:53:12 +0000
Message-ID: <583364.patch.9a28b33e89e2@nixpkgs.nixlore.dev>
In-Reply-To: <583364@nixpkgs.nixlore.dev>
References: <583364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583364/commits/9a28b33e89e25d90861acb45eb476148c2e093db
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-zinvolt/compare/v1.1.0...v1.1.1

Changelog: https://github.com/joostlek/python-zinvolt/releases/tag/v1.1.1
---
 pkgs/development/python-modules/zinvolt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zinvolt/default.nix b/pkgs/development/python-modules/zinvolt/default.nix
index 0020a567b8a7..5bed8ff97014 100644
--- a/pkgs/development/python-modules/zinvolt/default.nix
+++ b/pkgs/development/python-modules/zinvolt/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zinvolt";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-zinvolt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zt4iWfd0UXSwzOit5IBMkwg15kk0WQn3hPkTrFooa8k=";
+    hash = "sha256-/6Zy7TJN1QJsT5ci9l9ueUFFNBYuSyY7gEFvLOaqbyU=";
   };
 
   nativeBuildInputs = [
