From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pferd: 3.10.0 -> 3.10.1
Date: Mon, 02 Nov 2026 15:27:32 +0000
Message-ID: <582279.patch.47cee061f36d@nixpkgs.nixlore.dev>
In-Reply-To: <582279@nixpkgs.nixlore.dev>
References: <582279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582279/commits/47cee061f36d02abdb6ce395021e5e9ef5ee9d9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pferd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pferd/package.nix b/pkgs/by-name/pf/pferd/package.nix
index 7a9a9e5dd4d5..c4deff5edbc3 100644
--- a/pkgs/by-name/pf/pferd/package.nix
+++ b/pkgs/by-name/pf/pferd/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pferd";
-  version = "3.10.0";
+  version = "3.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Garmelon";
     repo = "PFERD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1QdX8Syh+vNA2tzPA7/PBxrxcEgYNlOtHX9Mr/BpudA=";
+    hash = "sha256-4jUWcI+BnR2m0gWxqv0gEXHF1esCkoDjGRJ82kxkI10=";
   };
 
   nativeBuildInputs = with python3Packages; [
