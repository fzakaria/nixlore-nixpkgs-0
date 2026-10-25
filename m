From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchmd-net: 3.0.3 -> 3.1.0
Date: Sun, 25 Oct 2026 00:37:59 +0000
Message-ID: <578575.patch.50fcdb6269d5@nixpkgs.nixlore.dev>
In-Reply-To: <578575@nixpkgs.nixlore.dev>
References: <578575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578575/commits/50fcdb6269d5582df7dd97f609154d9c7b6a646e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchmd-net/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchmd-net/default.nix b/pkgs/development/python-modules/torchmd-net/default.nix
index 2d1750a5141d..c6a98cd346c8 100644
--- a/pkgs/development/python-modules/torchmd-net/default.nix
+++ b/pkgs/development/python-modules/torchmd-net/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchmd-net";
-  version = "3.0.3";
+  version = "3.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "torchmd";
     repo = "torchmd-net";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FBeeNkc7mJQYmMwlsW3Un+3RHvErJM7rWKUqSCYYUCM=";
+    hash = "sha256-YfD9W7EFgDfFEnGPW3WCOQ1kcNCTX+hUgwBU+9F2OmI=";
   };
 
   build-system = [
