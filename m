From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x: 0-unstable-2026-02-03 -> 0-unstable-2026-02-10
Date: Fri, 13 Feb 2026 17:55:06 +0000
Message-ID: <490177.patch.e1334dddb6c2@nixpkgs.nixlore.dev>
In-Reply-To: <490177@nixpkgs.nixlore.dev>
References: <490177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490177/commits/e1334dddb6c24414296e298ffed409f9ebeeb3ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/snes9x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/snes9x.nix b/pkgs/applications/emulators/libretro/cores/snes9x.nix
index da8a3a0d8ef3..807ffcec7742 100644
--- a/pkgs/applications/emulators/libretro/cores/snes9x.nix
+++ b/pkgs/applications/emulators/libretro/cores/snes9x.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "0-unstable-2026-02-03";
+  version = "0-unstable-2026-02-10";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = "02f642cdadfaa8f9fa7ec674382d6c70a8b534d6";
-    hash = "sha256-4BqWxchxdq8pbWw3Iql786Iu/OY5VMT1pF8wowI26h0=";
+    rev = "5110899f86b0facb67ebd84200e3d43e4f7f4e01";
+    hash = "sha256-DniWaYte0N7xZq8w294CVxMWYeQO3wK91ECJp+LOv3k=";
   };
 
   makefile = "Makefile";
