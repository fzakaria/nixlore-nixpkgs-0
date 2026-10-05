From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] oxwm: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:03 +0000
Message-ID: <570393.patch.4362d9a0c96e@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/4362d9a0c96ecd7e94a2ff9b89281f6d14187ff9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxwm/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index aa3d944000aa..554e364fb51e 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -8,7 +8,6 @@
   libx11,
   libxft,
   libxinerama,
-  lua5_4,
   freetype,
   fontconfig,
   writableTmpDirAsHomeHook,
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxft
     libxinerama
-    lua5_4
     freetype
     fontconfig
   ];
