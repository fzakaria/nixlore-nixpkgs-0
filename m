From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.betacode: 1.0 -> 1.1
Date: Tue, 08 Sep 2026 18:53:47 +0000
Message-ID: <561376.patch.44f02cf321ee@nixpkgs.nixlore.dev>
In-Reply-To: <561376@nixpkgs.nixlore.dev>
References: <561376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561376/commits/44f02cf321eeb8d7d4113ea2a59a39b33816d4b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/betacode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/betacode/default.nix b/pkgs/development/python-modules/betacode/default.nix
index 2a78d4e55025..1bed1e9678ea 100644
--- a/pkgs/development/python-modules/betacode/default.nix
+++ b/pkgs/development/python-modules/betacode/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "betacode";
-  version = "1.0";
+  version = "1.1";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-JZtnjozpAehzUZbSSMnCrUKjiOmQ/YOD+XLRtVObBGk=";
+    hash = "sha256-TKYetG25qcvnbyvWAfGlouYDLSg0MnPOsPlWUrLCUR4=";
   };
   build-system = [ setuptools ];
   preBuild = "echo > README.rst";
