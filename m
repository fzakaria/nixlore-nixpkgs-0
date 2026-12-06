From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_qucs-s:_25.2.0_=E2=86=92_26.2.0?=
Date: Sun, 06 Dec 2026 16:07:49 +0000
Message-ID: <598358.patch.4ec21450a375@nixpkgs.nixlore.dev>
In-Reply-To: <598358@nixpkgs.nixlore.dev>
References: <598358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598358/commits/4ec21450a3756a25a43e9e2e752399ba8c21ea63
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qucs-s/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/qucs-s/package.nix b/pkgs/by-name/qu/qucs-s/package.nix
index c53546c3ee8a..7d94f047a308 100644
--- a/pkgs/by-name/qu/qucs-s/package.nix
+++ b/pkgs/by-name/qu/qucs-s/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qucs-s";
-  version = "25.2.0";
+  version = "26.2.0";
 
   src = fetchFromGitHub {
     owner = "ra3xdh";
     repo = "qucs_s";
     tag = finalAttrs.version;
-    hash = "sha256-U5XLjWKOXNjgYtlccNsPT1nUnEGi3NhkJ36jan2OSAw=";
+    hash = "sha256-k/zQcpovKqbC7upGDHJH7zgf4FjlkGbEuOpjlU2laho=";
   };
 
   postPatch = ''
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       qucs/CMakeLists.txt \
       qucs-transcalc/CMakeLists.txt \
       qucs-attenuator/CMakeLists.txt \
-      qucs-s-spar-viewer/CMakeLists.txt \
       ; do
       substituteInPlace "$filename" \
         --replace-fail 'fixup_bundle(' 'message(\"nixpkgs will not fixup_bundle: \" '
