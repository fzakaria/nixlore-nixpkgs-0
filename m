From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.tgbdual: 0-unstable-2026-05-11 -> 0-unstable-2026-08-23
Date: Sun, 30 Aug 2026 17:38:21 +0000
Message-ID: <558115.patch.385d109882b4@nixpkgs.nixlore.dev>
In-Reply-To: <558115@nixpkgs.nixlore.dev>
References: <558115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558115/commits/385d109882b46c8e9c9774d07869a2e8e938e31d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/tgbdual.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/tgbdual.nix b/pkgs/applications/emulators/libretro/cores/tgbdual.nix
index a8ed81dc7a7a..636f02b13f47 100644
--- a/pkgs/applications/emulators/libretro/cores/tgbdual.nix
+++ b/pkgs/applications/emulators/libretro/cores/tgbdual.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "tgbdual";
-  version = "0-unstable-2026-05-11";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "tgbdual-libretro";
-    rev = "bf816b096f1dca55ea805337d7c9e78d6b98d839";
-    hash = "sha256-HpvgFN37lPZpJqwUdM8qFSGcqUkYsqSCKCLMFHD6ggM=";
+    rev = "0392c9c469e653205e471114c7949c07c83bfce9";
+    hash = "sha256-Wv4QsfhLckApBwK4PPiTpEeAbq3q1MwKXdYm44d+Ykk=";
   };
 
   makefile = "Makefile";
