From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2026-02-28 -> 0-unstable-2026-03-09
Date: Tue, 10 Mar 2026 23:26:19 +0000
Message-ID: <498665.patch.7f3c4c96402b@nixpkgs.nixlore.dev>
In-Reply-To: <498665@nixpkgs.nixlore.dev>
References: <498665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498665/commits/7f3c4c96402bafc399517316daf6e75d2fedecf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/vice.nix b/pkgs/applications/emulators/libretro/cores/vice.nix
index 669660cb7d56..ccf7ca01f7bc 100644
--- a/pkgs/applications/emulators/libretro/cores/vice.nix
+++ b/pkgs/applications/emulators/libretro/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2026-02-28";
+  version = "0-unstable-2026-03-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "cd9b682b02c4ac3e3516acb4a1b6011bf1676c79";
-    hash = "sha256-7tqzsvbiwA8i1t+IjYuwFvg/BvoOy5WHjESCbzcj9jM=";
+    rev = "8818c3a39146b9a26df23a1e4880b4420f93a255";
+    hash = "sha256-Nw+F2hn97F1rKB2UOh/MMNrqmNj87XzRPgEptYoTe7o=";
   };
 
   makefile = "Makefile";
