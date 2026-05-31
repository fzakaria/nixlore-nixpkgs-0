From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oku: use fuse3
Date: Sun, 31 May 2026 04:53:05 +0000
Message-ID: <526216.patch.553e463e3d0a@nixpkgs.nixlore.dev>
In-Reply-To: <526216@nixpkgs.nixlore.dev>
References: <526216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526216/commits/553e463e3d0a75f4f571920f726fd2f8e6526958
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/oku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ok/oku/package.nix b/pkgs/by-name/ok/oku/package.nix
index 37a80f0c7efe..486d1232325b 100644
--- a/pkgs/by-name/ok/oku/package.nix
+++ b/pkgs/by-name/ok/oku/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   wrapGAppsHook4,
   pkg-config,
-  fuse,
+  fuse3,
   glib,
   gtk4,
   hicolor-icon-theme,
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    fuse
+    fuse3
     glib
     gtk4
     hicolor-icon-theme
