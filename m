From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.desmume: 0-unstable-2026-04-20 -> 0-unstable-2026-05-03
Date: Fri, 08 May 2026 02:43:16 +0000
Message-ID: <517896.patch.f970e8f00d18@nixpkgs.nixlore.dev>
In-Reply-To: <517896@nixpkgs.nixlore.dev>
References: <517896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517896/commits/f970e8f00d18f8075d52f47b8135f59ee0b2385e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/desmume.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/desmume.nix b/pkgs/applications/emulators/libretro/cores/desmume.nix
index a53dbfe8270f..e1009508362c 100644
--- a/pkgs/applications/emulators/libretro/cores/desmume.nix
+++ b/pkgs/applications/emulators/libretro/cores/desmume.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "desmume";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-05-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "desmume";
-    rev = "a4db60dc63f36134ffebfe524b56e87a0b05f20f";
-    hash = "sha256-v9jppfo85wR4KrblE9HtI/psQiQafn4OIXmDofxqOfc=";
+    rev = "a55c393de8ecf19df8111f65b8e12d08b9616520";
+    hash = "sha256-0+uSOg1asszgnDbdRsfWQY/E2Ky2tK3KxkcNV2mGjBQ=";
   };
 
   extraBuildInputs = [
