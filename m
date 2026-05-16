From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.desmume: 0-unstable-2026-05-03 -> 0-unstable-2026-05-16
Date: Sat, 16 May 2026 16:32:50 +0000
Message-ID: <521007.patch.41818c4d5507@nixpkgs.nixlore.dev>
In-Reply-To: <521007@nixpkgs.nixlore.dev>
References: <521007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521007/commits/41818c4d55075b00feddb47e64846db739c0471d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/desmume.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/desmume.nix b/pkgs/applications/emulators/libretro/cores/desmume.nix
index e1009508362c..d29d892714c5 100644
--- a/pkgs/applications/emulators/libretro/cores/desmume.nix
+++ b/pkgs/applications/emulators/libretro/cores/desmume.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "desmume";
-  version = "0-unstable-2026-05-03";
+  version = "0-unstable-2026-05-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "desmume";
-    rev = "a55c393de8ecf19df8111f65b8e12d08b9616520";
-    hash = "sha256-0+uSOg1asszgnDbdRsfWQY/E2Ky2tK3KxkcNV2mGjBQ=";
+    rev = "ae0f7f51f96d9b5741b47b425505a4a4224b91fa";
+    hash = "sha256-M8Z2Zk9wjEuOOg++Tk68A8hgCmE63nh9+oJhu4fsQsk=";
   };
 
   extraBuildInputs = [
