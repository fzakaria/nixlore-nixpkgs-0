From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.hatari: 0-unstable-2026-11-06 -> 0-unstable-2026-11-13
Date: Sat, 21 Nov 2026 12:06:23 +0000
Message-ID: <591256.patch.8a9d17082b86@nixpkgs.nixlore.dev>
In-Reply-To: <591256@nixpkgs.nixlore.dev>
References: <591256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591256/commits/8a9d17082b863d8581fd5ef14ad87fc6cc4c0088
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/hatari.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/hatari.nix b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
index 146ee7bc78d4..40e53dca1363 100644
--- a/pkgs/by-name/li/libretroPackages/cores/hatari.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "0-unstable-2026-11-06";
+  version = "0-unstable-2026-11-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "hatari";
-    rev = "819c2f7fb2e3aaea5ce6a7db99836af3a985fcbd";
-    hash = "sha256-ncPdxJHn9wpRWDwWFEhv6fA5mKIWMlHE15toInOYc0g=";
+    rev = "4edc56f4e2add886ed5406854d12f95fdfdf67b6";
+    hash = "sha256-h8GM2gqxy327VZYZ07M4yvoh2BC6MPGe0Pxw2XqxOoA=";
   };
 
   extraNativeBuildInputs = [ cmake ];
