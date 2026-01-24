From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rootbar: update meta
Date: Sat, 24 Jan 2026 14:13:08 +0000
Message-ID: <483371.patch.da12881f5e47@nixpkgs.nixlore.dev>
In-Reply-To: <483371@nixpkgs.nixlore.dev>
References: <483371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483371/commits/da12881f5e475716637553d4dc5e9022b46468e2
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correcting project’s English syntax errors.
---
 pkgs/by-name/ro/rootbar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rootbar/package.nix b/pkgs/by-name/ro/rootbar/package.nix
index 8223469ba7bb..64099d166d76 100644
--- a/pkgs/by-name/ro/rootbar/package.nix
+++ b/pkgs/by-name/ro/rootbar/package.nix
@@ -38,11 +38,11 @@ gcc14Stdenv.mkDerivation {
 
   meta = {
     homepage = "https://hg.sr.ht/~scoopta/rootbar";
-    description = "Bar for Wayland WMs";
+    description = "Bar for wlroots-based Wayland compositors";
     mainProgram = "rootbar";
     longDescription = ''
-      Root Bar is a bar for wlroots based wayland compositors such as sway and
-      was designed to address the lack of good bars for wayland.
+      Root Bar is a bar for wlroots-based Wayland compositors such as Sway and
+      was designed to address the lack of good bars for Wayland.
     '';
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
