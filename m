From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_042/100]_ocamlPackages.happy-eyeballs:_2.0.2_=E2=86=92_2?= =?utf-8?q?.1.0?=
Date: Fri, 23 Oct 2026 07:23:59 +0000
Message-ID: <577695.patch.2783e1806895@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/2783e18068950f50e4b797920e7ab7d290c86761
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/happy-eyeballs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
index 01f3aeeb486b..8f7c5a605072 100644
--- a/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/default.nix
@@ -11,11 +11,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "happy-eyeballs";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/roburio/happy-eyeballs/releases/download/v${finalAttrs.version}/happy-eyeballs-${finalAttrs.version}.tbz";
-    hash = "sha256-C9yLKA8FtciilZgjgvCX1MtxP/BV9pPP1/5kqN5t3Yw=";
+    hash = "sha256-Ct4Vt44VZW0X/qk9CG5D9s7r5INjDGDM6sIIYn298ao=";
   };
 
   propagatedBuildInputs = [
@@ -29,7 +29,7 @@ buildDunePackage (finalAttrs: {
   meta = {
     description = "Connecting to a remote host via IP version 4 or 6";
     homepage = "https://github.com/roburio/happy-eyeballs";
-    license = lib.licenses.isc;
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       vbgl
       ulrikstrid
