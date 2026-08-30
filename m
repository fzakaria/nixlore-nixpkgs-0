From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pcfx: 0-unstable-2026-04-22 -> 0-unstable-2026-08-23
Date: Sun, 30 Aug 2026 17:04:34 +0000
Message-ID: <558107.patch.0bd39e73d6d8@nixpkgs.nixlore.dev>
In-Reply-To: <558107@nixpkgs.nixlore.dev>
References: <558107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558107/commits/0bd39e73d6d87394fc2dacd5a867563b842c81be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/beetle-pcfx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-pcfx.nix b/pkgs/applications/emulators/libretro/cores/beetle-pcfx.nix
index 0f5331ab92a7..1ff5f2a42c14 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-pcfx.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-pcfx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pcfx";
-  version = "0-unstable-2026-04-22";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pcfx-libretro";
-    rev = "650c30ea2203636a1716675854d11c608ed6eacc";
-    hash = "sha256-xB3O7N23bS2IAaWuvxIXfVodua8s1dcbZ2XAB0Lt6gc=";
+    rev = "0580dee757adfdb9bf8b9c24693dde5f3d0a78a1";
+    hash = "sha256-4y0seZ2Jj3vUBiBL5+lT65YvmZi037rK7lXjCqaY90Y=";
   };
 
   makefile = "Makefile";
