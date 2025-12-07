From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] komikku: add missing glib-networking
Date: Sun, 07 Dec 2025 03:52:39 +0000
Message-ID: <468604.patch.5f5e787061b4@nixpkgs.nixlore.dev>
In-Reply-To: <468604@nixpkgs.nixlore.dev>
References: <468604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468604/commits/5f5e787061b482346ab959a96eb56fe78059abac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc7991ef877c9e32976362a07ba1b8b357cd9dd6)
---
 pkgs/by-name/ko/komikku/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 5789304c0b9e..ec6dad3d07d0 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -4,6 +4,7 @@
   desktop-file-utils,
   gettext,
   glib,
+  glib-networking,
   gobject-introspection,
   blueprint-compiler,
   gtk4,
@@ -48,6 +49,7 @@ python3.pkgs.buildPythonApplication rec {
 
   buildInputs = [
     glib
+    glib-networking
     gtk4
     libadwaita
     libglycin
