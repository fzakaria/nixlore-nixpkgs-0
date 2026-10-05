From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] openscenegraph: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:02 +0000
Message-ID: <570393.patch.d49bd40f31d1@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/d49bd40f31d1fb8376b325ffc5ece5dae8e70009
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscenegraph/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/op/openscenegraph/package.nix b/pkgs/by-name/op/openscenegraph/package.nix
index 36717494c811..e8b215c96838 100644
--- a/pkgs/by-name/op/openscenegraph/package.nix
+++ b/pkgs/by-name/op/openscenegraph/package.nix
@@ -48,8 +48,6 @@
   libvncserver,
   lasSupport ? false,
   liblas,
-  luaSupport ? false,
-  lua,
   sdlSupport ? false,
   SDL2,
   restSupport ? false,
@@ -107,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional pdfSupport poppler
     ++ lib.optional vncSupport libvncserver
     ++ lib.optional lasSupport liblas
-    ++ lib.optional luaSupport lua
     ++ lib.optional sdlSupport SDL2
     ++ lib.optional restSupport asio
     ++ lib.optionals withExamples [ fltk ]
