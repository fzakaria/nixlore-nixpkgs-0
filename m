From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cometx: 3.6.8 -> 3.6.9
Date: Mon, 03 Aug 2026 19:50:53 +0000
Message-ID: <548914.patch.3d2ef8a09db2@nixpkgs.nixlore.dev>
In-Reply-To: <548914@nixpkgs.nixlore.dev>
References: <548914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548914/commits/3d2ef8a09db2e6b16133a7dc0aaefd624ada7ca8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cometx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cometx/default.nix b/pkgs/development/python-modules/cometx/default.nix
index 4c25ae345505..6d55eca07aee 100644
--- a/pkgs/development/python-modules/cometx/default.nix
+++ b/pkgs/development/python-modules/cometx/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cometx";
-  version = "3.6.8";
+  version = "3.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "comet-ml";
     repo = "cometx";
     tag = finalAttrs.version;
-    hash = "sha256-Pcu4KEh3EXXrmyTysxtl2aFj3G4dcqBfrKT1pkPQ4Oo=";
+    hash = "sha256-pt+aa4FgPl7Rm+Xr0AglSZtmbXx8cOeh5xTptLHmMF0=";
   };
 
   build-system = [ setuptools ];
