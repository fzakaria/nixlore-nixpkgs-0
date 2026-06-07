From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.easydict: add changelog
Date: Sun, 07 Jun 2026 15:51:16 +0000
Message-ID: <529174.patch.f8e851cada22@nixpkgs.nixlore.dev>
In-Reply-To: <529174@nixpkgs.nixlore.dev>
References: <529174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529174/commits/f8e851cada226cd6069d4db4f4165951fe0d3660
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easydict/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/easydict/default.nix b/pkgs/development/python-modules/easydict/default.nix
index 718457fbbc46..c82b370e1c0e 100644
--- a/pkgs/development/python-modules/easydict/default.nix
+++ b/pkgs/development/python-modules/easydict/default.nix
@@ -19,8 +19,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "easydict" ];
 
   meta = {
+    description = "Access dict values as attributes (works recursively)";
     homepage = "https://github.com/makinacorpus/easydict";
+    changelog = "https://github.com/makinacorpus/easydict/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3;
-    description = "Access dict values as attributes (works recursively)";
   };
 })
