From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvz-portable-unwrapped: 0.2.7 -> 0.3.0
Date: Sun, 29 Nov 2026 12:57:58 +0000
Message-ID: <595025.patch.261885725db6@nixpkgs.nixlore.dev>
In-Reply-To: <595025@nixpkgs.nixlore.dev>
References: <595025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595025/commits/261885725db6a88baf50c3ac56766bec3a660ccc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pv/pvz-portable-unwrapped/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
index 26821c78055a..738630cd92ab 100644
--- a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
+++ b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
@@ -11,7 +11,8 @@
   libpng,
   libvorbis,
   libmpg123,
-  SDL2,
+  sdl3,
+  sdl3-mixer,
   python3,
   imagemagick,
   libicns,
@@ -23,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pvz-portable-unwrapped";
-  version = "0.2.7";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "wszqkzqk";
     repo = "PvZ-Portable";
     tag = finalAttrs.version;
-    hash = "sha256-qEKAFk21nScV/J1gzQ7no/NqhCK1lZOI6iSuHxvvzt4=";
+    hash = "sha256-wW627PWA8Xekb85f7yZPAg1qP48KsK2K1MBoGmBfedU=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libvorbis
     libmpg123
-    SDL2
+    sdl3
+    sdl3-mixer
     (python3.withPackages (ps: [ ps.pyyaml ]))
   ];
 
