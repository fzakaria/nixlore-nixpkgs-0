From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] automake: 1.19 -> 1.20
Date: Sat, 07 Nov 2026 16:53:33 +0000
Message-ID: <584572.patch.6f117f257392@nixpkgs.nixlore.dev>
In-Reply-To: <584572@nixpkgs.nixlore.dev>
References: <584572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584572/commits/6f117f257392f5871037e16574bc4c482c4be5f2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.gnu.org/archive/html/info-gnu/2026-11/msg00000.html
---
 pkgs/by-name/au/automake/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/automake/package.nix b/pkgs/by-name/au/automake/package.nix
index 7951427e4dd3..097e8eb406f4 100644
--- a/pkgs/by-name/au/automake/package.nix
+++ b/pkgs/by-name/au/automake/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "automake";
-  version = "1.19";
+  version = "1.20";
 
   src = fetchurl {
     url = "mirror://gnu/automake/automake-${finalAttrs.version}.tar.xz";
-    hash = "sha256-4+LC46vzeJgTjbW2wdHcNckWDFl4vnlH0sdBcFJR1EU=";
+    hash = "sha256-9vNNrUy+OVcVdisHEPfFEeOb1c93fmuVgYzL7PdxQkg=";
   };
 
   strictDeps = true;
@@ -39,10 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    branch = "1.19";
+    branch = "1.20";
     homepage = "https://www.gnu.org/software/automake/";
     description = "GNU standard-compliant makefile generator";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     longDescription = ''
       GNU Automake is a tool for automatically generating
       `Makefile.in' files compliant with the GNU Coding
