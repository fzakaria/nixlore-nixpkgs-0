From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] bazaar: 0.7.15 -> 0.8.1
Date: Sat, 23 May 2026 23:01:47 +0000
Message-ID: <523480.patch.a08c62de8cac@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/a08c62de8cac85fd081772db80a20ac69fd8f484
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kolunmi/bazaar/compare/v0.7.8...v0.8.1
---
 pkgs/by-name/ba/bazaar/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 260cacae8c1f..0768b6623617 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -14,6 +14,7 @@
   glib-networking,
   glycin-loaders,
   gtk4,
+  gtksourceview5,
   json-glib,
   libadwaita,
   libdex,
@@ -33,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
-  version = "0.7.15";
+  version = "0.8.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -49,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bazaar-org";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+52W2iU8rdzN4cCxjkKe80qAbvyeqkvDYRRIiBB5yCg=";
+    hash = "sha256-Ni2WfZu4LpCIXueGJYnZ2c7sCQ9VJAeI9zVNNrh7BLE=";
   };
 
   nativeBuildInputs = [
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     flatpak
     glib-networking
     gtk4
+    gtksourceview5
     json-glib
     libadwaita
     libdex
