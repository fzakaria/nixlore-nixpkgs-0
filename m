From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.pyzonneplan: 0.3.0 -> 0.3.2
Date: Thu, 03 Dec 2026 01:25:53 +0000
Message-ID: <596878.patch.7cfdb95392a6@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/7cfdb95392a68ebb462c12928d6efaae141ce706
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/pyzonneplan/compare/v0.3.0...v0.3.2

Changelog: https://github.com/erwindouna/pyzonneplan/releases/tag/v0.3.2
---
 pkgs/development/python-modules/pyzonneplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzonneplan/default.nix b/pkgs/development/python-modules/pyzonneplan/default.nix
index a3fbe50976f0..0b59645bb963 100644
--- a/pkgs/development/python-modules/pyzonneplan/default.nix
+++ b/pkgs/development/python-modules/pyzonneplan/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyzonneplan";
-  version = "0.3.0";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyzonneplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BL1Nik4zDOt8b0bw2y1mX+T3Ze6gqQS1EVszaTfUVaQ=";
+    hash = "sha256-sjE1Z2Odh5yC+kfGuEeF+n/gJyXtrWvFonfT4lM21T4=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
