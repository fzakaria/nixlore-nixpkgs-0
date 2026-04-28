From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.thepowdertoy: 0-unstable-2025-09-16 -> 0-unstable-2026-04-20
Date: Tue, 28 Apr 2026 23:09:01 +0000
Message-ID: <514584.patch.23fe94b54c94@nixpkgs.nixlore.dev>
In-Reply-To: <514584@nixpkgs.nixlore.dev>
References: <514584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514584/commits/23fe94b54c94732372a7adc8c4eee851cb6d78c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/thepowdertoy.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix b/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix
index a70c7c15ba8b..bbae8f0394d2 100644
--- a/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix
+++ b/pkgs/applications/emulators/libretro/cores/thepowdertoy.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "thepowdertoy";
-  version = "0-unstable-2025-09-16";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ThePowderToy";
-    rev = "cb3cd4c2e5beddb98b34e6b800fa24e8f96322d9";
-    hash = "sha256-k3XWkkSuQC3IBhhI96qkTrlGH/oJu941HaAvR28V5i0=";
+    rev = "dcb5e41f1f9800192ea07ea43459413c5a065d9f";
+    hash = "sha256-FDotG/ngmrxgyN7YQ8SK/ZQHKWkwZ5hhg0qsNNXmaNc=";
   };
 
   extraNativeBuildInputs = [ cmake ];
