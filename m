From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.hatari: 0-unstable-2026-04-20 -> 0-unstable-2026-06-10
Date: Sun, 14 Jun 2026 03:28:42 +0000
Message-ID: <531549.patch.b058f8c07d87@nixpkgs.nixlore.dev>
In-Reply-To: <531549@nixpkgs.nixlore.dev>
References: <531549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531549/commits/b058f8c07d87d53fc6d36779773d8b53fd5ddb26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/hatari.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/hatari.nix b/pkgs/applications/emulators/libretro/cores/hatari.nix
index 88480119bb42..1214fe8b1ece 100644
--- a/pkgs/applications/emulators/libretro/cores/hatari.nix
+++ b/pkgs/applications/emulators/libretro/cores/hatari.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-06-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "hatari";
-    rev = "6aa7c7079b3186025ebc6bad4b4251aa359a3947";
-    hash = "sha256-17L2EpLGwkWA/9XTgtIq+PNABGvgdBQDsAfAZFRKLOE=";
+    rev = "c605d3aa342f2ad8f915f94bf03bae018e1be7b7";
+    hash = "sha256-UJyfIt5+anXaqqMmL9JNTBvXu5bmyMYloYc8fWxx2m0=";
   };
 
   extraNativeBuildInputs = [ which ];
