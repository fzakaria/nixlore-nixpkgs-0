From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.translate-toolkit: 3.19.19 -> 3.20.6
Date: Wed, 18 Nov 2026 14:43:32 +0000
Message-ID: <589941.patch.a4744dc7b11d@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/a4744dc7b11d16ce387c812b18366e21d0e3585a
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/translate/translate/compare/3.19.19...3.20.6

Changelog: https://docs.translatehouse.org/projects/translate-toolkit/en/latest/releases/3.20.6.html
---
 pkgs/development/python-modules/translate-toolkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
index 5b5d825ad149..ebb0803d7ef8 100644
--- a/pkgs/development/python-modules/translate-toolkit/default.nix
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "translate-toolkit";
-  version = "3.19.19";
+  version = "3.20.6";
   pyproject = true;
 
   # nixpkgs-update: no auto update
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     owner = "translate";
     repo = "translate";
     tag = finalAttrs.version;
-    hash = "sha256-TWEVrZHtMgXn4oG3Wfx3LMbAoX1S770PCdRoq/qKzZE=";
+    hash = "sha256-eA5mBWgUDRvP8yvtCBjS+6vdtnvl5WGyMs8S/T7Mwas=";
   };
 
   build-system = [ setuptools-scm ];
