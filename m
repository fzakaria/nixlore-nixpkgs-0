From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.swh-storage: 4.1.1 -> 4.2.0
Date: Tue, 26 May 2026 21:28:06 +0000
Message-ID: <524599.patch.adf6c8852305@nixpkgs.nixlore.dev>
In-Reply-To: <524599@nixpkgs.nixlore.dev>
References: <524599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524599/commits/adf6c88523051e4ced3219e178209438f402197a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-storage/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/swh-storage/default.nix b/pkgs/development/python-modules/swh-storage/default.nix
index 326619bcd86d..2ea26f31bad7 100644
--- a/pkgs/development/python-modules/swh-storage/default.nix
+++ b/pkgs/development/python-modules/swh-storage/default.nix
@@ -33,7 +33,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-storage";
-  version = "4.1.1";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-storage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AY2IcRJG19oSy2usI9JZTEKYLI3SEiLpNisqD7zus8A=";
+    hash = "sha256-l9ElZtpJBryFvBLtXQZ7NiYH6FvyarmoWzTkTg7E8gw=";
   };
 
   build-system = [
@@ -50,11 +50,6 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
-  pythonRelaxDeps = [
-    # we patched click 8.2.1
-    "click"
-  ];
-
   dependencies = [
     backports-entry-points-selectable
     cassandra-driver
