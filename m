From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyenphase: 4.4.0 -> 4.4.1
Date: Sat, 31 Oct 2026 13:53:51 +0000
Message-ID: <581414.patch.f34b685d1223@nixpkgs.nixlore.dev>
In-Reply-To: <581414@nixpkgs.nixlore.dev>
References: <581414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581414/commits/f34b685d12230d72f7120d01bd869027a4a2e80d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyenphase/pyenphase/compare/v4.4.0...v4.4.1

Changelog: https://github.com/pyenphase/pyenphase/blob/v4.4.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyenphase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyenphase/default.nix b/pkgs/development/python-modules/pyenphase/default.nix
index 71ed39f4ca0e..563c5bb563b8 100644
--- a/pkgs/development/python-modules/pyenphase/default.nix
+++ b/pkgs/development/python-modules/pyenphase/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyenphase";
-  version = "4.4.0";
+  version = "4.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyenphase";
     repo = "pyenphase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-suQIFJ9k3jzWp+tQx/ts232Nd633WmlYAWQBPMXwZJU=";
+    hash = "sha256-t0QIBYzBSOn7QmOJKTPDunjFGalHpohTZwskbUEQDY8=";
   };
 
   pythonRelaxDeps = [ "tenacity" ];
