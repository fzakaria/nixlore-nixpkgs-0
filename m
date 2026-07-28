From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appstream-glib: 0.8.3 -> 0.8.4
Date: Tue, 28 Jul 2026 03:45:39 +0000
Message-ID: <546541.patch.045820c203fe@nixpkgs.nixlore.dev>
In-Reply-To: <546541@nixpkgs.nixlore.dev>
References: <546541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546541/commits/045820c203fe877879ea2c781a69fcd93fad0117
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appstream-glib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
index cd38a4762c8f..d36437dc23b2 100644
--- a/pkgs/by-name/ap/appstream-glib/package.nix
+++ b/pkgs/by-name/ap/appstream-glib/package.nix
@@ -26,7 +26,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "appstream-glib";
-  version = "0.8.3";
+  version = "0.8.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hughsie";
     repo = "appstream-glib";
     tag = "appstream_glib_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-GjXrYV+EBduhG88LaxQWICKuUDJeeotcZgqgaG0/dqo=";
+    hash = "sha256-lad8+OAdHlKhch6oxQJOA93wGAs5KcmzggD+4N18ZXA=";
   };
 
   nativeBuildInputs = [
