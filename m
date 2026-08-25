From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyscan: 0.1.4 -> 2.1.3
Date: Tue, 25 Aug 2026 01:33:26 +0000
Message-ID: <556277.patch.5d23d92c27e7@nixpkgs.nixlore.dev>
In-Reply-To: <556277@nixpkgs.nixlore.dev>
References: <556277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556277/commits/5d23d92c27e7a3cf92a9731f7ce17a30d0154c3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyscan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyscan/package.nix b/pkgs/by-name/py/pyscan/package.nix
index 7482b3eb7691..1dde51029347 100644
--- a/pkgs/by-name/py/pyscan/package.nix
+++ b/pkgs/by-name/py/pyscan/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyscan";
-  version = "0.1.4";
+  version = "2.1.3";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -22,12 +22,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ohaswin";
     repo = "pyscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n1mwOYntWyW7lPKPLgG7PteTRh3mly5vqbKy2R/9xnw=";
+    hash = "sha256-I5Chs9N/ZH7NM1CsaIKjO0eS68/t+wZaHGEO59Ur/+8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-QzFUoHfvjd6ZMkKIsGXIVyks2LxdJblIiQccsOoYcJs=";
+    hash = "sha256-Y3fxKYpGJCX4VECe0mmP2lDZc4efd9tNXY8YLeQXXRk=";
   };
 
   build-system = [
