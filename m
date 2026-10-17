From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.labgrid: 26.0 -> 26.0.1
Date: Sat, 17 Oct 2026 05:17:51 +0000
Message-ID: <575131.patch.832bab04fc71@nixpkgs.nixlore.dev>
In-Reply-To: <575131@nixpkgs.nixlore.dev>
References: <575131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575131/commits/832bab04fc7133d54a46550ec3ebd6501981496a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labgrid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 9863e41d97a0..62e228e3df55 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "labgrid";
-  version = "26.0";
+  version = "26.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "labgrid-project";
     repo = "labgrid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SX7FIaSl2sy1hMPEmgGCQQAzXUeFZRw/CrXf/ZHRBDU=";
+    hash = "sha256-rHEWh78DbDF/k0jalNXOisi/v3+ft3aI8oj5iaxJbWY=";
   };
 
   passthru.updateScript = nix-update-script { };
