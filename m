From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-07-29 -> 0-unstable-2026-08-11
Date: Wed, 12 Aug 2026 18:08:57 +0000
Message-ID: <551978.patch.e869330d0144@nixpkgs.nixlore.dev>
In-Reply-To: <551978@nixpkgs.nixlore.dev>
References: <551978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551978/commits/e869330d01440c2e717c5daf958a1d4f10994a17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/stella.nix b/pkgs/applications/emulators/libretro/cores/stella.nix
index 73ebc6fec6c7..385315551ebb 100644
--- a/pkgs/applications/emulators/libretro/cores/stella.nix
+++ b/pkgs/applications/emulators/libretro/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-07-29";
+  version = "0-unstable-2026-08-11";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "154a467c3a1ba6fa1d85c6776ac4f3b27558e5ad";
-    hash = "sha256-oD0JCgb6csW+LC7TsF2ei7OEaDY5fzj5B8MyKCrr+SU=";
+    rev = "9bbd209f4a9505b1cd58242fa4b6790da020adcb";
+    hash = "sha256-MbQ9JAPsqBRTmCkTUQmC9mwNk8XUH7evJ1hSr7+/qx8=";
   };
 
   makefile = "Makefile";
