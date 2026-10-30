From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.fastapi-pagination: 0.15.16 -> 0.16.1
Date: Fri, 30 Oct 2026 09:01:58 +0000
Message-ID: <580874.patch.0737bdfe61cc@nixpkgs.nixlore.dev>
In-Reply-To: <580874@nixpkgs.nixlore.dev>
References: <580874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580874/commits/0737bdfe61cc9b07f952d8287ed9c0494158730f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uriyyo/fastapi-pagination/compare/0.15.16...0.16.1

Changelog: https://github.com/uriyyo/fastapi-pagination/releases/tag/0.16.1
---
 .../development/python-modules/fastapi-pagination/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-pagination/default.nix b/pkgs/development/python-modules/fastapi-pagination/default.nix
index abe23ecaffd7..666cd3a98c1f 100644
--- a/pkgs/development/python-modules/fastapi-pagination/default.nix
+++ b/pkgs/development/python-modules/fastapi-pagination/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-pagination";
-  version = "0.15.16";
+  version = "0.16.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "uriyyo";
     repo = "fastapi-pagination";
     tag = finalAttrs.version;
-    hash = "sha256-hsJbtR11Ej7lh8rqndnp47XdM67IypyT6cheMfskmio=";
+    hash = "sha256-xW9zzW7FY/jQSh1XDv8mdYyO5Tts2MTC9Dl1ag/jNwY=";
   };
 
   build-system = [
