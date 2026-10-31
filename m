From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyportainer: 1.0.50 -> 1.0.51
Date: Sat, 31 Oct 2026 13:53:40 +0000
Message-ID: <581413.patch.4f27c477793a@nixpkgs.nixlore.dev>
In-Reply-To: <581413@nixpkgs.nixlore.dev>
References: <581413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581413/commits/4f27c477793af39eedb387f44f7b36d46676404e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/pyportainer/compare/v1.0.50...v1.0.51

Changelog: https://github.com/erwindouna/pyportainer/releases/tag/v1.0.51
---
 pkgs/development/python-modules/pyportainer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index 7726a2037cf3..21870da30e2d 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyportainer";
-  version = "1.0.50";
+  version = "1.0.51";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+nilVMVp8A8uGvF4C4Hn+kC3CbuGjLYQZeyZOkloLPI=";
+    hash = "sha256-TZey9Xyk9fZdmupncL1k+wBhmJTJf6vnMbJijdNTvsY=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
