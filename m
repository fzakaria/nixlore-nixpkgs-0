From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.circuitbreaker: 2.1.3 -> 2.2.0
Date: Thu, 10 Dec 2026 08:00:45 +0000
Message-ID: <600218.patch.0e7ae770e5a8@nixpkgs.nixlore.dev>
In-Reply-To: <600218@nixpkgs.nixlore.dev>
References: <600218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600218/commits/0e7ae770e5a835d700c04f3a5ff851a90b6f7bd7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabfuel/circuitbreaker/compare/2.1.3...2.2.0
---
 pkgs/development/python-modules/circuitbreaker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/circuitbreaker/default.nix b/pkgs/development/python-modules/circuitbreaker/default.nix
index a1fbb7c9145c..e3c81d81a8e4 100644
--- a/pkgs/development/python-modules/circuitbreaker/default.nix
+++ b/pkgs/development/python-modules/circuitbreaker/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "circuitbreaker";
-  version = "2.1.3";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabfuel";
     repo = "circuitbreaker";
     tag = finalAttrs.version;
-    hash = "sha256-7BpYGhha0PTYzsE9CsN4KxfJW/wm2i6V+uAeamBREBQ=";
+    hash = "sha256-HRVgm51EamL/15xJhiaAWJs5R6RTunPxOfC/Io/43Q0=";
   };
 
   build-system = [ setuptools ];
