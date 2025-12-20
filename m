From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] python3Packages.ekey-bionyxpy: 1.0.0 -> 1.0.1
Date: Sat, 20 Dec 2025 10:31:20 +0000
Message-ID: <472664.patch.22376ca4c138@nixpkgs.nixlore.dev>
In-Reply-To: <472664@nixpkgs.nixlore.dev>
References: <472664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472664/commits/22376ca4c1387987a6d2bfe3f28c28e3b462abd0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/richardpolzer/ekey-bionyx-api/compare/1.0.0...1.0.1

Changelog: https://github.com/richardpolzer/ekey-bionyx-api/releases/tag/1.0.1
---
 pkgs/development/python-modules/ekey-bionyxpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ekey-bionyxpy/default.nix b/pkgs/development/python-modules/ekey-bionyxpy/default.nix
index 322d87b4b185..0dc9943eebef 100644
--- a/pkgs/development/python-modules/ekey-bionyxpy/default.nix
+++ b/pkgs/development/python-modules/ekey-bionyxpy/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "ekey-bionyxpy";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "richardpolzer";
     repo = "ekey-bionyx-api";
     tag = version;
-    hash = "sha256-wKgIQp+E1fzOrp2Xx14RXvtxQMOb0rFkI55q2Rw+JNg=";
+    hash = "sha256-V4xYv+mjU4QO/+hOq3TH8b/X9PVP95i6apYkcqVDIWY=";
   };
 
   build-system = [ setuptools ];
