From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-ext-applet-mare-player: Fix build with system aws-lc
Date: Mon, 09 Nov 2026 22:11:20 +0000
Message-ID: <585732.patch.ccf2cc280204@nixpkgs.nixlore.dev>
In-Reply-To: <585732@nixpkgs.nixlore.dev>
References: <585732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585732/commits/ccf2cc2802040c905ba8280a66d58962e1e679e2
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix b/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix
index 72eab9c13e31..b77a18a22dbd 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix
@@ -6,6 +6,7 @@
   libcosmicAppHook,
   just,
   pkg-config,
+  aws-lc,
   dbus,
   glib,
   glib-networking,
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     dbus
     glib
     glib-networking
