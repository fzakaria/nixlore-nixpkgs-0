From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireplumber: replace systemd dependency with systemdLibs
Date: Fri, 07 Aug 2026 18:50:50 +0000
Message-ID: <550277.patch.9958bc5d04c6@nixpkgs.nixlore.dev>
In-Reply-To: <550277@nixpkgs.nixlore.dev>
References: <550277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550277/commits/9958bc5d04c6732a44160c241d329f7f9a3567a7
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireplumber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
index 3cf1eb7c3881..892003a10851 100644
--- a/pkgs/by-name/wi/wireplumber/package.nix
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -15,7 +15,7 @@
   gobject-introspection,
   # runtime deps
   glib,
-  systemd,
+  systemdLibs,
   lua5_4,
   pipewire,
   # options
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemd
+    systemdLibs
     lua5_4
     pipewire
   ];
