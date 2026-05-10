From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] crossmacro: remove unused mesa dependency
Date: Sun, 10 May 2026 07:45:59 +0000
Message-ID: <518611.patch.3ac147b5abbc@nixpkgs.nixlore.dev>
In-Reply-To: <518611@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611/commits/3ac147b5abbcb730405751f128b217c9bdac2670
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs perfectly fine without it.
---
 pkgs/by-name/cr/crossmacro/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cr/crossmacro/package.nix b/pkgs/by-name/cr/crossmacro/package.nix
index 07856440a205..d1252016121d 100644
--- a/pkgs/by-name/cr/crossmacro/package.nix
+++ b/pkgs/by-name/cr/crossmacro/package.nix
@@ -18,7 +18,6 @@
   libxfixes,
   libxtst,
   libglvnd,
-  mesa,
   wayland,
   libxkbcommon,
   glib,
@@ -71,7 +70,6 @@ buildDotnetModule rec {
     libxtst
     glib
     libglvnd
-    mesa
     wayland
     libxkbcommon
   ];
