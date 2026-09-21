From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gepa: 0.1.3 -> 0.1.4
Date: Mon, 21 Sep 2026 14:27:56 +0000
Message-ID: <565562.patch.2f91c5a75a89@nixpkgs.nixlore.dev>
In-Reply-To: <565562@nixpkgs.nixlore.dev>
References: <565562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565562/commits/2f91c5a75a89c336940f602e7cd2945ed71b5314
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gepa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gepa/default.nix b/pkgs/development/python-modules/gepa/default.nix
index c1fb3cbf8783..ced60e9dd8d5 100644
--- a/pkgs/development/python-modules/gepa/default.nix
+++ b/pkgs/development/python-modules/gepa/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gepa";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "gepa-ai";
     repo = "gepa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9gxOfjiOK1BP+YiAY4SufohMyPaUM5c7jJfJsGnRgSs=";
+    hash = "sha256-s9/Vjzd5/JFuMgT9huiURu6I8qlxsRagi4h6v+75IxM=";
   };
 
   build-system = [ setuptools ];
