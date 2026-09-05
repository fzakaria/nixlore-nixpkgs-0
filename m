From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclebane: 24.10.0 -> 26.9.0
Date: Sat, 05 Sep 2026 14:53:48 +0000
Message-ID: <560227.patch.b82b74c713ff@nixpkgs.nixlore.dev>
In-Reply-To: <560227@nixpkgs.nixlore.dev>
References: <560227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560227/commits/b82b74c713ff4eebe642e52bf01ce5f3ee1d7cf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyclebane/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclebane/default.nix b/pkgs/development/python-modules/cyclebane/default.nix
index 89c70942dd27..f77eb533eed2 100644
--- a/pkgs/development/python-modules/cyclebane/default.nix
+++ b/pkgs/development/python-modules/cyclebane/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclebane";
-  version = "24.10.0";
+  version = "26.9.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scipp";
     repo = "cyclebane";
     tag = finalAttrs.version;
-    hash = "sha256-vD/Ajym37GdsJ7iMuhao1SgX+Pd7aapc3b2oujwcopk=";
+    hash = "sha256-2OSDOlhAt6zHYP86+u2/J9n1muVuyA18YDNJNqP5Cg8=";
   };
 
   build-system = [
