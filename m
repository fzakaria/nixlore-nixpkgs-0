From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polysh: 1.0.7 -> 1.0.8
Date: Wed, 21 Oct 2026 18:15:26 +0000
Message-ID: <576940.patch.82f11bc0ccbb@nixpkgs.nixlore.dev>
In-Reply-To: <576940@nixpkgs.nixlore.dev>
References: <576940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576940/commits/82f11bc0ccbb2199c8956328b005a8ef45908a42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polysh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
index 1d0448f6daf0..1a4ccee645f9 100644
--- a/pkgs/by-name/po/polysh/package.nix
+++ b/pkgs/by-name/po/polysh/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "polysh";
-  version = "1.0.7";
+  version = "1.0.8";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "innogames";
     repo = "polysh";
     tag = "polysh-${finalAttrs.version}";
-    hash = "sha256-wWI/dvwXwvVWia5GAjZfEBo4pbVqxiivaKh5k3qq8CU=";
+    hash = "sha256-NmTjiE1sxqxkgw46GxXlB6tiSX6a9PvQ0WQve3CkJlg=";
   };
 
   build-system = with python3Packages; [
