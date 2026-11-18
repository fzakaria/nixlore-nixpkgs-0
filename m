From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mariadb:_2.0.0_=E2=86=92_2.2.1?=
Date: Wed, 18 Nov 2026 09:47:10 +0000
Message-ID: <589857.patch.9e88212b4133@nixpkgs.nixlore.dev>
In-Reply-To: <589857@nixpkgs.nixlore.dev>
References: <589857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589857/commits/9e88212b4133534fd18bea7433b0c1ee39cfccc8
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mariadb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mariadb/default.nix b/pkgs/development/ocaml-modules/mariadb/default.nix
index 9c41bb616d47..ab2cf789f0d2 100644
--- a/pkgs/development/ocaml-modules/mariadb/default.nix
+++ b/pkgs/development/ocaml-modules/mariadb/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mariadb";
-  version = "2.0.0";
+  version = "2.2.1";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-community/ocaml-mariadb/releases/download/${finalAttrs.version}/mariadb-${finalAttrs.version}.tbz";
-    hash = "sha256-MnsGPH4gAs401Y8/uvrvRx21stQSVrU9RYpC2T8TEcw=";
+    url = "https://github.com/ocaml-community/ocaml-mariadb/releases/download/v${finalAttrs.version}/mariadb-v${finalAttrs.version}.tbz";
+    hash = "sha256-ztKZMrfdD3tncRGYtVlx58kmlyj1NBhaBk/sLSdYPy0=";
   };
 
   buildInputs = [
