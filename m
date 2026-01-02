From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] muse: remove lash
Date: Fri, 02 Jan 2026 12:51:22 +0000
Message-ID: <476232.patch.589e673a2799@nixpkgs.nixlore.dev>
In-Reply-To: <476232@nixpkgs.nixlore.dev>
References: <476232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476232/commits/589e673a27994ba5e07aacd20fd6326ed15c6074
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lash has not been maintained upstream since 2009, and it doesn't build
with GCC 15
---
 pkgs/by-name/mu/muse/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mu/muse/package.nix b/pkgs/by-name/mu/muse/package.nix
index ff1bdfd0131f..f0d6400dc821 100644
--- a/pkgs/by-name/mu/muse/package.nix
+++ b/pkgs/by-name/mu/muse/package.nix
@@ -9,7 +9,6 @@
   dssi,
   fluidsynth,
   ladspaH,
-  lash,
   libinstpatch,
   libjack2,
   liblo,
@@ -51,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     dssi
     fluidsynth
     ladspaH
-    lash
     libinstpatch
     libjack2
     liblo
