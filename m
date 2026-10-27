From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyenphase: 4.2.0 -> 4.4.0
Date: Tue, 27 Oct 2026 19:38:48 +0000
Message-ID: <579766.patch.25c8e6b3a0ce@nixpkgs.nixlore.dev>
In-Reply-To: <579766@nixpkgs.nixlore.dev>
References: <579766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579766/commits/25c8e6b3a0ce324c451e9a4053a1b7380b0175b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyenphase/pyenphase/compare/v4.2.0...v4.4.0

Changelog: https://github.com/pyenphase/pyenphase/blob/v4.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyenphase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyenphase/default.nix b/pkgs/development/python-modules/pyenphase/default.nix
index 4101c942fbd6..71ed39f4ca0e 100644
--- a/pkgs/development/python-modules/pyenphase/default.nix
+++ b/pkgs/development/python-modules/pyenphase/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyenphase";
-  version = "4.2.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyenphase";
     repo = "pyenphase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hBcctLol7mBcRVjMgUtp+VYVkmoXXER1tEAu8MwexzY=";
+    hash = "sha256-suQIFJ9k3jzWp+tQx/ts232Nd633WmlYAWQBPMXwZJU=";
   };
 
   pythonRelaxDeps = [ "tenacity" ];
