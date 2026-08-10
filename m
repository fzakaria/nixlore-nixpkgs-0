From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.logbook: 1.9.2 -> 1.10.1
Date: Mon, 10 Aug 2026 11:05:16 +0000
Message-ID: <551098.patch.50fb6605e4ca@nixpkgs.nixlore.dev>
In-Reply-To: <551098@nixpkgs.nixlore.dev>
References: <551098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551098/commits/50fb6605e4caeca17a95510546cd196f6e919059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logbook/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index 1eced7911e03..ffd1114b4a3c 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "logbook";
-  version = "1.9.2";
+  version = "1.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getlogbook";
     repo = "logbook";
     tag = finalAttrs.version;
-    hash = "sha256-/oaBUIMsDwyxjQU57BpwXQfDMBNSDAI7fqtem/4QqKw=";
+    hash = "sha256-D71ZeRUTj9ykOzqIrf+zBmjC7EUhiBScjuyWmwRQeiY=";
   };
 
   build-system = [
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-xIjcK69rwtE86DfvD9qXEn8MDIvU0Dl+d4Fmw9BUuCM=";
+    hash = "sha256-t0QDTeXpej36MCQsSco0F41JfZGMPVcY2861cfJTwLk=";
   };
 
   optional-dependencies = {
