From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyporscheconnectapi: 0.2.9 -> 0.2.10
Date: Wed, 11 Nov 2026 00:06:15 +0000
Message-ID: <586487.patch.49048b969d84@nixpkgs.nixlore.dev>
In-Reply-To: <586487@nixpkgs.nixlore.dev>
References: <586487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586487/commits/49048b969d8400116e9aa8e6fcb30b84e70763ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CJNE/pyporscheconnectapi/compare/0.2.9...0.2.10

Changelog: https://github.com/CJNE/pyporscheconnectapi/releases/tag/0.2.10
---
 .../python-modules/pyporscheconnectapi/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyporscheconnectapi/default.nix b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
index aa81cf34a975..29891ae246e6 100644
--- a/pkgs/development/python-modules/pyporscheconnectapi/default.nix
+++ b/pkgs/development/python-modules/pyporscheconnectapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyporscheconnectapi";
-  version = "0.2.9";
+  version = "0.2.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CJNE";
     repo = "pyporscheconnectapi";
     tag = finalAttrs.version;
-    hash = "sha256-y0HijZ8nS4XUnNLz0NtIiO4YRY0HkU8yPGyq6EA84uw=";
+    hash = "sha256-iC+KzQS3KC/QuidoBEQzSVs+QCElcPHQpSCygcgHEXo=";
   };
 
   postPatch = ''
