From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dfir-ntfs: 1.1.19 -> 1.1.20
Date: Fri, 20 Nov 2026 01:01:15 +0000
Message-ID: <590689.patch.74e111aa351b@nixpkgs.nixlore.dev>
In-Reply-To: <590689@nixpkgs.nixlore.dev>
References: <590689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590689/commits/74e111aa351b711cc3e21165e59bcf1da6da958a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dfir_ntfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
index 28014bd95854..6fd002f757a7 100644
--- a/pkgs/development/python-modules/dfir_ntfs/default.nix
+++ b/pkgs/development/python-modules/dfir_ntfs/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dfir-ntfs";
-  version = "1.1.19";
+  version = "1.1.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "msuhanov";
     repo = "dfir_ntfs";
     tag = finalAttrs.version;
-    hash = "sha256-iZd8qFLm77Fv8iUAB5M75u9a3SSBHqUEtZ8CPq8g7Ps=";
+    hash = "sha256-7Ogn3oUrsdeeyQ6WdunJDY0NClzUUjL7brQt6j7IETo=";
   };
 
   build-system = [ setuptools ];
