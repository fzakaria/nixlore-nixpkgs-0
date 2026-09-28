From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] zathuraPkgs.zathura_cb: 2026.05.10 -> 2026.07.18
Date: Mon, 28 Sep 2026 21:17:33 +0000
Message-ID: <568026.patch.0ae5216f01d4@nixpkgs.nixlore.dev>
In-Reply-To: <568026@nixpkgs.nixlore.dev>
References: <568026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568026/commits/0ae5216f01d4456b3af72864a9ef56cee2dcc5ac
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs gtk4
---
 pkgs/applications/misc/zathura/cb/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/cb/default.nix b/pkgs/applications/misc/zathura/cb/default.nix
index ec3b8d21b835..79f122c6d1bf 100644
--- a/pkgs/applications/misc/zathura/cb/default.nix
+++ b/pkgs/applications/misc/zathura/cb/default.nix
@@ -7,6 +7,7 @@
   pkg-config,
   zathura_core,
   girara,
+  gtk4,
   gettext,
   libarchive,
   desktop-file-utils,
@@ -17,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zathura-cb";
-  version = "2026.05.10";
+  version = "2026.07.18";
 
   src = fetchFromGitHub {
     owner = "pwmt";
     repo = "zathura-cb";
     tag = finalAttrs.version;
-    hash = "sha256-rSRUNPmmAXmxarAE+y4cwfvAZ9AajeaWLWoRFo5DZ7M=";
+    hash = "sha256-zZ5iqSSzZqhMI1VfQI9ChV2b6cDMM2UnVXrvxjD55zg=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    gtk4
     libarchive
     zathura_core
     girara
