From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cliff: use unversioned cmd2
Date: Sat, 14 Nov 2026 20:49:40 +0000
Message-ID: <588344.patch.e36e80a2fed3@nixpkgs.nixlore.dev>
In-Reply-To: <588344@nixpkgs.nixlore.dev>
References: <588344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588344/commits/e36e80a2fed368e6d758eb1f0d24542abb98373f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cliff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index 4ab0d30cc9f7..3a516f33732c 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   autopage,
-  cmd2_4,
+  cmd2,
   openstackdocstheme,
   pbr,
   prettytable,
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     autopage
-    cmd2_4
+    cmd2
     prettytable
     pyyaml
     stevedore
