From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.pop-shell: migrate to typescript 7
Date: Sun, 06 Sep 2026 11:57:09 +0000
Message-ID: <560511.patch.e396991f07a9@nixpkgs.nixlore.dev>
In-Reply-To: <560511@nixpkgs.nixlore.dev>
References: <560511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560511/commits/e396991f07a9eb6893a6c0fc3ffb6e4f68818710
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/pop-shell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/pop-shell/default.nix b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
index d23566606675..8b8621c617ac 100644
--- a/pkgs/desktops/gnome/extensions/pop-shell/default.nix
+++ b/pkgs/desktops/gnome/extensions/pop-shell/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   glib,
   gjs,
-  typescript_5,
+  typescript_7,
   unstableGitUpdater,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     glib
     gjs
-    typescript_5
+    typescript_7
   ];
 
   buildInputs = [ gjs ];
