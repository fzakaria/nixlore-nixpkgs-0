From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toppler: use gimp2
Date: Fri, 03 Oct 2025 15:21:50 +0000
Message-ID: <448263.patch.6c7eb8fccb86@nixpkgs.nixlore.dev>
In-Reply-To: <448263@nixpkgs.nixlore.dev>
References: <448263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448263/commits/6c7eb8fccb8622868dd5015cf2fe531e2b18e7b9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toppler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toppler/package.nix b/pkgs/by-name/to/toppler/package.nix
index e1a118094795..c8db49d899f8 100644
--- a/pkgs/by-name/to/toppler/package.nix
+++ b/pkgs/by-name/to/toppler/package.nix
@@ -10,7 +10,7 @@
   gettext,
   povray,
   imagemagick,
-  gimp,
+  gimp2,
 
   sdl2-compat,
   SDL2_mixer,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     povray
     imagemagick
-    gimp
+    gimp2
     # GIMP needs a writable home
     writableTmpDirAsHomeHook
   ];
