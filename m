From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_056/100]_gtk-frdp:_0-unstable-2025-08-15_=E2=86=92_0-uns?= =?utf-8?q?table-2026-02-24?=
Date: Thu, 19 Mar 2026 11:26:40 +0000
Message-ID: <501286.patch.0f3ff79e8316@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/0f3ff79e8316ae7821d7e3b3d65a10c385247cdb
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gtk-frdp/-/compare/b59dc88624511311576dca607d3cb9317569de34...5351db944c9df7bac071be8dc7398aed23fc57ca
---
 pkgs/by-name/gt/gtk-frdp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-frdp/package.nix b/pkgs/by-name/gt/gtk-frdp/package.nix
index 42c2c20f9762..56105152fafb 100644
--- a/pkgs/by-name/gt/gtk-frdp/package.nix
+++ b/pkgs/by-name/gt/gtk-frdp/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "gtk-frdp";
-  version = "0-unstable-2025-08-15";
+  version = "0-unstable-2026-02-24";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gtk-frdp";
-    rev = "b59dc88624511311576dca607d3cb9317569de34";
-    hash = "sha256-6zCaegBshOLQWeHtUYOaofbUVK797vyn5bdpwHD0Z/s=";
+    rev = "5351db944c9df7bac071be8dc7398aed23fc57ca";
+    hash = "sha256-wcjdV9+kJD7kpZVcWxTImK+xex0SIlydsrfX6mr+asE=";
   };
 
   nativeBuildInputs = [
