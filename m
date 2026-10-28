From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyportainer: 1.0.49 -> 1.0.50
Date: Wed, 28 Oct 2026 05:03:00 +0000
Message-ID: <579928.patch.7e779fc4f513@nixpkgs.nixlore.dev>
In-Reply-To: <579928@nixpkgs.nixlore.dev>
References: <579928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579928/commits/7e779fc4f513c4390c9dd78b3279df2b17c6e799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/pyportainer/compare/v1.0.49...v1.0.50

Changelog: https://github.com/erwindouna/pyportainer/releases/tag/v1.0.50
---
 pkgs/development/python-modules/pyportainer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index 9e72a812357b..7726a2037cf3 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyportainer";
-  version = "1.0.49";
+  version = "1.0.50";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EnrLaPiJM8TUzJDw1c2rfa33sd2NQlv1PO4vYQwK81Y=";
+    hash = "sha256-+nilVMVp8A8uGvF4C4Hn+kC3CbuGjLYQZeyZOkloLPI=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
