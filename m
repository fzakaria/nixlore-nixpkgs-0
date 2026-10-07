From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sciline: 26.8.0 -> 26.9.0
Date: Wed, 07 Oct 2026 03:13:00 +0000
Message-ID: <571162.patch.8240ed82495f@nixpkgs.nixlore.dev>
In-Reply-To: <571162@nixpkgs.nixlore.dev>
References: <571162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571162/commits/8240ed82495f79b70317c82e8b545939975acafe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sciline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sciline/default.nix b/pkgs/development/python-modules/sciline/default.nix
index b89bf6a24afc..22c7c4979909 100644
--- a/pkgs/development/python-modules/sciline/default.nix
+++ b/pkgs/development/python-modules/sciline/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sciline";
-  version = "26.8.0";
+  version = "26.9.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scipp";
     repo = "sciline";
     tag = finalAttrs.version;
-    hash = "sha256-FJZjwQGuh8joRPIdA8aQ/MG6GhLVQfp0BtTQkMc4hzI=";
+    hash = "sha256-jXMe1MVPxur5c79MIZB8gyKM471GVyuiCFsxOWB1qzo=";
   };
 
   build-system = [
