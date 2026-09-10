From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pcfx: 0-unstable-2026-08-23 -> 0-unstable-2026-09-04
Date: Thu, 10 Sep 2026 10:15:40 +0000
Message-ID: <561872.patch.9e6693b4cb92@nixpkgs.nixlore.dev>
In-Reply-To: <561872@nixpkgs.nixlore.dev>
References: <561872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561872/commits/9e6693b4cb92e5c39e9fc9cd65ea8802a3161e5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pcfx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pcfx.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pcfx.nix
index 1ff5f2a42c14..fedb5dee99a0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pcfx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pcfx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pcfx";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pcfx-libretro";
-    rev = "0580dee757adfdb9bf8b9c24693dde5f3d0a78a1";
-    hash = "sha256-4y0seZ2Jj3vUBiBL5+lT65YvmZi037rK7lXjCqaY90Y=";
+    rev = "c1650bad5fbdcc3c3ccd45e29e3983e1ccf16cff";
+    hash = "sha256-gqippUOmzEkfxFf0PorK6FdyXvcXhkIhGderR7wBNWQ=";
   };
 
   makefile = "Makefile";
