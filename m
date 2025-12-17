From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serial-studio: 3.1.10-unstable-2025-12-12 -> continuous-unstable-2025-12-17
Date: Wed, 17 Dec 2025 07:49:12 +0000
Message-ID: <471580.patch.5ca867ba915d@nixpkgs.nixlore.dev>
In-Reply-To: <471580@nixpkgs.nixlore.dev>
References: <471580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471580/commits/5ca867ba915d93b7f7466e6f6b547fc4b15bf6de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serial-studio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
index 1505a8941d8c..fbf1c282cc88 100644
--- a/pkgs/by-name/se/serial-studio/package.nix
+++ b/pkgs/by-name/se/serial-studio/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "serial-studio";
-  version = "3.1.10-unstable-2025-12-12";
+  version = "continuous-unstable-2025-12-17";
 
   src = fetchFromGitHub {
     owner = "Serial-Studio";
     repo = "Serial-Studio";
-    rev = "b2e8b5430da59969dd697636677873f3f6c10c7c";
-    hash = "sha256-O/KAYKpVGn2Q0CPaReh564P5l+ilHuQYRJ4w5aFKZmg=";
+    rev = "149b8757fbb1d20e4ae58d5f292900465b51ad10";
+    hash = "sha256-ywL4pYvCWPGAUMssCgWqfJn4pTP3/5FKf/lErWIGoWg=";
     fetchSubmodules = true;
   };
 
