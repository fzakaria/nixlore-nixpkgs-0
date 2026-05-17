From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.quicknes: 0-unstable-2026-04-20 -> 0-unstable-2026-05-11
Date: Sun, 17 May 2026 22:17:26 +0000
Message-ID: <521387.patch.2e853be7842e@nixpkgs.nixlore.dev>
In-Reply-To: <521387@nixpkgs.nixlore.dev>
References: <521387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521387/commits/2e853be7842e770ab1f4816ad58cfeaf55ded84b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/quicknes.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/quicknes.nix b/pkgs/applications/emulators/libretro/cores/quicknes.nix
index beb36cb6b7ff..78151466a51c 100644
--- a/pkgs/applications/emulators/libretro/cores/quicknes.nix
+++ b/pkgs/applications/emulators/libretro/cores/quicknes.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "quicknes";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-05-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "QuickNES_Core";
-    rev = "7848e1ac22b1c69d056ae4cb57710651ff1dd169";
-    hash = "sha256-cgoLO1572XoDDBJiEFglWtbo3vk5EXu/U3Pn7zrxqM8=";
+    rev = "a0ec494c417f365c578f3dacadb04383e4a99ade";
+    hash = "sha256-q1AS4mASF2gaiGyuM6a/Z57bp0DPRQADlM+snb3iNSg=";
   };
 
   makefile = "Makefile";
