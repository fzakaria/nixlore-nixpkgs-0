From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxsession: use gtk3
Date: Wed, 12 Aug 2026 02:21:32 +0000
Message-ID: <551718.patch.20943d752fda@nixpkgs.nixlore.dev>
In-Reply-To: <551718@nixpkgs.nixlore.dev>
References: <551718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551718/commits/20943d752fda9de35766574b5f59f72deca8f060
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no more gtk2 here

Part of #410814
---
 pkgs/by-name/lx/lxsession/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lx/lxsession/package.nix b/pkgs/by-name/lx/lxsession/package.nix
index f15d5dc90ad9..d23101981afe 100644
--- a/pkgs/by-name/lx/lxsession/package.nix
+++ b/pkgs/by-name/lx/lxsession/package.nix
@@ -10,7 +10,7 @@
   libxslt,
   pkg-config,
   wrapGAppsHook3,
-  gtk2-x11,
+  gtk3,
   libx11,
   polkit,
   vala,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk2-x11
+    gtk3
     libx11
     polkit
     vala
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-man"
     "--disable-buildin-clipboard"
     "--disable-buildin-polkit"
+    "--enable-gtk3"
   ];
 
   postPatch = ''
