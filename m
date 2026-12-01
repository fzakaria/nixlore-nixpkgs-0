From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.hatari: 0-unstable-2026-11-13 -> 0-unstable-2026-11-29
Date: Tue, 01 Dec 2026 16:15:43 +0000
Message-ID: <596162.patch.1df463caf63b@nixpkgs.nixlore.dev>
In-Reply-To: <596162@nixpkgs.nixlore.dev>
References: <596162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596162/commits/1df463caf63bd9f50c2207df7f59b5fa4d4610f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/hatari.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/hatari.nix b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
index 40e53dca1363..f23b7041e346 100644
--- a/pkgs/by-name/li/libretroPackages/cores/hatari.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "0-unstable-2026-11-13";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "hatari";
-    rev = "4edc56f4e2add886ed5406854d12f95fdfdf67b6";
-    hash = "sha256-h8GM2gqxy327VZYZ07M4yvoh2BC6MPGe0Pxw2XqxOoA=";
+    rev = "97182f74909036b99ac898f9fc6b6f420a6a7941";
+    hash = "sha256-UCMIrNwbf1xh0d+69X6QSgpVR3ykHM0HXoGsjVVN/jw=";
   };
 
   extraNativeBuildInputs = [ cmake ];
