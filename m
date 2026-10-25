From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.10.0 -> 0.10.2
Date: Sun, 25 Oct 2026 16:07:35 +0000
Message-ID: <578869.patch.f0a1d6584fc4@nixpkgs.nixlore.dev>
In-Reply-To: <578869@nixpkgs.nixlore.dev>
References: <578869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578869/commits/f0a1d6584fc4c8dd870948ae5d9c4e50867c28e4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.10.0...0.10.2

Changelog: https://github.com/trufae/parla/releases/tag/0.10.2
---
 pkgs/by-name/pa/parla/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 036c8bdf7508..616b0d8be707 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -6,6 +6,7 @@
   json-glib,
   lib,
   libadwaita,
+  libzip,
   meson,
   ninja,
   nix-update-script,
@@ -19,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.10.0";
+  version = "0.10.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -27,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-J6/Woq2Ch8ksahNUqrdQST6Iz887RLJzk3/Hm40jj+k=";
+    hash = "sha256-UqKo++yqXwT+W8ljwJs2cwJ/EeHsxlo6xbzcFwfW7t0=";
   };
 
   nativeBuildInputs = [
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     json-glib
     libadwaita
+    libzip
     webkitgtk_6_0
   ]
   ++ (with gst_all_1; [
