From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wtforms_3_3: 3.3.1 -> 3.3.2
Date: Thu, 12 Nov 2026 13:21:39 +0000
Message-ID: <587197.patch.0e12bcef2d20@nixpkgs.nixlore.dev>
In-Reply-To: <587197@nixpkgs.nixlore.dev>
References: <587197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587197/commits/0e12bcef2d20c28b1253a9928e763b3cf6133bc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wtforms/3_3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms/3_3.nix b/pkgs/development/python-modules/wtforms/3_3.nix
index b73bad7f1a9e..2640c7e1e8a7 100644
--- a/pkgs/development/python-modules/wtforms/3_3.nix
+++ b/pkgs/development/python-modules/wtforms/3_3.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wtforms";
-  version = "3.3.1";
+  version = "3.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtforms";
     repo = "wtforms";
     tag = finalAttrs.version;
-    hash = "sha256-4UmvzAcEt+dsXLGfAHgG/uN4QEh9uQvMgrjWJn65wIE=";
+    hash = "sha256-vV9gWOq2WrJCltcpYvEYZl1vxyK+CyHJEAwiIY+stXk=";
   };
 
   build-system = [
