From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox-pure: 0-unstable-2026-02-01 -> 0-unstable-2026-02-05
Date: Wed, 11 Feb 2026 09:41:41 +0000
Message-ID: <489371.patch.36a34e0da1fa@nixpkgs.nixlore.dev>
In-Reply-To: <489371@nixpkgs.nixlore.dev>
References: <489371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489371/commits/36a34e0da1fa2a3e476f6af58a9dfdd5a228de53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/dosbox-pure.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix b/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix
index 8b91a6f195a1..7ccf48d09dfd 100644
--- a/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix
+++ b/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "0-unstable-2026-02-01";
+  version = "0-unstable-2026-02-05";
 
   src = fetchFromGitHub {
     owner = "schellingb";
     repo = "dosbox-pure";
-    rev = "77f067eed8e0ea2ad9e86fbc690922f1f1671fc4";
-    hash = "sha256-mIeTBcx3XK4V2+t4MGc8klhDODuDDACFlI/758zDLPc=";
+    rev = "6fe60a669e8781d738150ad2353b87c1e1de7dd4";
+    hash = "sha256-6hIevmWusjg8Wr9A5ov6RLovirtOIEhHtEYLQ7EHVh0=";
   };
 
   hardeningDisable = [ "format" ];
