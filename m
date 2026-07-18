From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-decorator: 5.2.0.20260519 -> 5.2.0.20260712
Date: Sat, 18 Jul 2026 12:24:32 +0000
Message-ID: <543216.patch.5068e82cf54a@nixpkgs.nixlore.dev>
In-Reply-To: <543216@nixpkgs.nixlore.dev>
References: <543216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543216/commits/5068e82cf54a3cdeb7e7197621d5caf7e31cc4b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-decorator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-decorator/default.nix b/pkgs/development/python-modules/types-decorator/default.nix
index 660ded79dd37..09a7050380ed 100644
--- a/pkgs/development/python-modules/types-decorator/default.nix
+++ b/pkgs/development/python-modules/types-decorator/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-decorator";
-  version = "5.2.0.20260519";
+  version = "5.2.0.20260712";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_decorator";
     inherit (finalAttrs) version;
-    hash = "sha256-tbI7Lw0RwGdIeAaX00XIpoT8LQx1PwjugGNmDZ16I9k=";
+    hash = "sha256-KJDwX+PGVUa69QAP1fHu1NHJW65VFuI+FzW3taTdmMY=";
   };
 
   build-system = [ setuptools ];
