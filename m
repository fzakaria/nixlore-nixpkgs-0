From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weatherflow4py: 1.5.10 -> 1.5.12
Date: Thu, 15 Oct 2026 07:33:55 +0000
Message-ID: <574324.patch.ccfa495a7acb@nixpkgs.nixlore.dev>
In-Reply-To: <574324@nixpkgs.nixlore.dev>
References: <574324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574324/commits/ccfa495a7acb1e7ceafc859818f44d5d8098de2d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeeftor/weatherflow4py/compare/v1.5.10...v1.5.12

Changelog: https://github.com/jeeftor/weatherflow4py/releases/tag/v1.5.12
---
 pkgs/development/python-modules/weatherflow4py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weatherflow4py/default.nix b/pkgs/development/python-modules/weatherflow4py/default.nix
index 31cb92031a7b..6ba152ceeaf9 100644
--- a/pkgs/development/python-modules/weatherflow4py/default.nix
+++ b/pkgs/development/python-modules/weatherflow4py/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weatherflow4py";
-  version = "1.5.10";
+  version = "1.5.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "weatherflow4py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QpZgy7mKx6bmHu+0fLSMxqRCAkU/M+Fg2eC9KPQTSQA=";
+    hash = "sha256-lMGJu2rkguwKFIkCDyiTzJscor5A3okFUwzN/T+uTcs=";
   };
 
   build-system = [ hatchling ];
