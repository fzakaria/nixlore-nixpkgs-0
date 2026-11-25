From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planify: 4.20.0 -> 4.21.0
Date: Wed, 25 Nov 2026 23:08:05 +0000
Message-ID: <593334.patch.14e088252beb@nixpkgs.nixlore.dev>
In-Reply-To: <593334@nixpkgs.nixlore.dev>
References: <593334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593334/commits/14e088252beb6ba8c32d874e109bdc2df7ba42a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alainm23/planify/compare/v4.20.0...v4.21.0
---
 pkgs/by-name/pl/planify/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index 0920d9c47646..70ed59e124db 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -15,7 +15,6 @@
   gst_all_1,
   gtk4,
   gtksourceview5,
-  gxml,
   json-glib,
   libadwaita,
   libgee,
@@ -30,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "planify";
-  version = "4.20.0";
+  version = "4.21.0";
 
   src = fetchFromGitHub {
     owner = "alainm23";
     repo = "planify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0d5EzbPs2MIdnIjLGBY6JRmXJ/NFjO4DPom0WY989mQ=";
+    hash = "sha256-Lhlm6p3c5Gi20aHMWAZ0oOJDlJzGH8pI454cDRwIWIg=";
     fetchSubmodules = true;
   };
 
@@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
     gtk4
     gtksourceview5
-    gxml
     json-glib
     libadwaita
     libgee
