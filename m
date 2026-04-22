From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.hatari: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Wed, 22 Apr 2026 17:18:07 +0000
Message-ID: <512465.patch.5cbc0847b647@nixpkgs.nixlore.dev>
In-Reply-To: <512465@nixpkgs.nixlore.dev>
References: <512465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512465/commits/5cbc0847b6475ac2555ec17a33e7f093823a620b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/hatari.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/hatari.nix b/pkgs/applications/emulators/libretro/cores/hatari.nix
index 56f9c0969af3..88480119bb42 100644
--- a/pkgs/applications/emulators/libretro/cores/hatari.nix
+++ b/pkgs/applications/emulators/libretro/cores/hatari.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "hatari";
-    rev = "00af13a379e7839399ff2939807f050b7fc49a0e";
-    hash = "sha256-mPe9+RX9DsrJkmydXqEBrR7EMwijhjj/yJPB2QlK3/U=";
+    rev = "6aa7c7079b3186025ebc6bad4b4251aa359a3947";
+    hash = "sha256-17L2EpLGwkWA/9XTgtIq+PNABGvgdBQDsAfAZFRKLOE=";
   };
 
   extraNativeBuildInputs = [ which ];
