From: "Nona" <bloodstainedqueen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueprint-compiler: update src to point to GNOME gitlab
Date: Sun, 09 Nov 2025 15:37:35 +0000
Message-ID: <460085.patch.4b04af0c21c4@nixpkgs.nixlore.dev>
In-Reply-To: <460085@nixpkgs.nixlore.dev>
References: <460085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460085/commits/4b04af0c21c4d0243b57c66092e415acf09e5372
X-GitHub-Login: lovelymono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jwestman/blueprint-compiler has been moved to GNOME/blueprint-compiler.
updates the package src (fetchFromGitLab) and homepage URLs to point to
the new URL.
---
 pkgs/by-name/bl/blueprint-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
index ff9b8ab44a22..8de33e20aa1b 100644
--- a/pkgs/by-name/bl/blueprint-compiler/package.nix
+++ b/pkgs/by-name/bl/blueprint-compiler/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
-    owner = "jwestman";
+    owner = "GNOME";
     repo = "blueprint-compiler";
     rev = "v${finalAttrs.version}";
     hash = "sha256-3vAFkP/psM/IsFtzVOIVSU77Z+RV4d3N70U7ggrDqfo=";
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Markup language for GTK user interface files";
     mainProgram = "blueprint-compiler";
-    homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
+    homepage = "https://gitlab.gnome.org/GNOME/blueprint-compiler";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [
       benediktbroich
