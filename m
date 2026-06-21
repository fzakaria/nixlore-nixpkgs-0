From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/57] edopro: Add libdecor for window decorations in Wayland mode
Date: Sun, 21 Jun 2026 21:12:13 +0000
Message-ID: <534037.patch.ed4dd6d68442@nixpkgs.nixlore.dev>
In-Reply-To: <534037@nixpkgs.nixlore.dev>
References: <534037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534037/commits/ed4dd6d6844261e99ae071677e5bf77ab96c463a
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edopro/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index b1cbf4532474..d3970d5dea77 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -19,6 +19,7 @@
   freetype,
   irrlicht,
   libevent,
+  libdecor,
   libgit2,
   libGL,
   libGLU,
@@ -276,6 +277,7 @@ let
         --prefix PATH : ${lib.makeBinPath [ mono ]} \
         --prefix LD_LIBRARY_PATH : ${
           lib.makeLibraryPath [
+            libdecor
             libGL
             libx11
             libxkbcommon
