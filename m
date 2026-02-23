From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] libretro.freeintv: 0-unstable-2025-12-26 -> 0-unstable-2026-02-24
Date: Mon, 23 Feb 2026 15:08:23 +0000
Message-ID: <493357.patch.ba1738670565@nixpkgs.nixlore.dev>
In-Reply-To: <493357@nixpkgs.nixlore.dev>
References: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357/commits/ba1738670565e57ced6aabdcab7496ea55df808e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/freeintv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/freeintv.nix b/pkgs/applications/emulators/libretro/cores/freeintv.nix
index ad2b5638a110..ad091224dae7 100644
--- a/pkgs/applications/emulators/libretro/cores/freeintv.nix
+++ b/pkgs/applications/emulators/libretro/cores/freeintv.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "freeintv";
-  version = "0-unstable-2025-12-26";
+  version = "0-unstable-2026-02-24";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "freeintv";
-    rev = "df5a5312985b66b1ec71b496868641e40b7ad1c9";
-    hash = "sha256-xpcDAvxHvnuiQiWBYSwPKGE+Zg1lcs/6L4hMhpb1G1g=";
+    rev = "0e0e58503386304c5e7ac860c135583bc52e2e49";
+    hash = "sha256-uRkLF3LSiAMV/k8R8PuE0QZUnc1YEYe0rmccQz6H43A=";
   };
 
   makefile = "Makefile";
