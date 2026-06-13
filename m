From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-compose: 1.5.0 -> 1.6.0
Date: Sat, 13 Jun 2026 04:11:10 +0000
Message-ID: <531230.patch.cba87f58b97c@nixpkgs.nixlore.dev>
In-Reply-To: <531230@nixpkgs.nixlore.dev>
References: <531230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531230/commits/cba87f58b97c3ced074df99cf5507f230a2c9e7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-compose/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman-compose/package.nix b/pkgs/by-name/po/podman-compose/package.nix
index d0169a667af0..b3c452607184 100644
--- a/pkgs/by-name/po/podman-compose/package.nix
+++ b/pkgs/by-name/po/podman-compose/package.nix
@@ -5,7 +5,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  version = "1.5.0";
+  version = "1.6.0";
   pname = "podman-compose";
   pyproject = true;
 
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     repo = "podman-compose";
     owner = "containers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AEnq0wsDHaCxefaEX4lB+pCAIKzN0oyaBNm7t7tK/yI=";
+    hash = "sha256-zkXLZfYWpIaQYoUU7GcGnkuTBmhzpJkyojbzFuTR5FI=";
   };
 
   build-system = [
