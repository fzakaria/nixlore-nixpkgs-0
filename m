From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.hatari: 0-unstable-2026-06-10 -> 0-unstable-2026-07-28
Date: Tue, 28 Jul 2026 10:05:06 +0000
Message-ID: <546612.patch.01fc1be54bba@nixpkgs.nixlore.dev>
In-Reply-To: <546612@nixpkgs.nixlore.dev>
References: <546612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546612/commits/01fc1be54bba45436dfbe7b68ab5f673bb2e9126
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/hatari.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/hatari.nix b/pkgs/applications/emulators/libretro/cores/hatari.nix
index 1214fe8b1ece..7bc9ca4def96 100644
--- a/pkgs/applications/emulators/libretro/cores/hatari.nix
+++ b/pkgs/applications/emulators/libretro/cores/hatari.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "0-unstable-2026-06-10";
+  version = "0-unstable-2026-07-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "hatari";
-    rev = "c605d3aa342f2ad8f915f94bf03bae018e1be7b7";
-    hash = "sha256-UJyfIt5+anXaqqMmL9JNTBvXu5bmyMYloYc8fWxx2m0=";
+    rev = "97faf4271c67a5336fba6bb7960c77bdc5d29f9e";
+    hash = "sha256-Jkq7FKpf+zMaRk6XG31Sco3iXklPvVh/MDm5p52JMRo=";
   };
 
   extraNativeBuildInputs = [ which ];
