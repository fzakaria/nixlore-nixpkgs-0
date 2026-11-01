From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylamarzocco: 2.4.4 -> 2.5.4
Date: Sun, 01 Nov 2026 22:48:17 +0000
Message-ID: <581984.patch.7538cdaae73b@nixpkgs.nixlore.dev>
In-Reply-To: <581984@nixpkgs.nixlore.dev>
References: <581984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581984/commits/7538cdaae73b86863811137f7d7020780a3fc956
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylamarzocco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index 8d938b10064f..b306b05a5714 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylamarzocco";
-  version = "2.4.4";
+  version = "2.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "pylamarzocco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-urKFdze1WRg3lm8W55mn6yUC014P+ZDE2eDeiMQ0PtA=";
+    hash = "sha256-qYgOmaSZraxALXce/rg0Xpzx9mdRpYa/oqi+6Ka0ksM=";
   };
 
   build-system = [ setuptools ];
