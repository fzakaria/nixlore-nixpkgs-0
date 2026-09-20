From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pd777: 0-unstable-2026-06-19 -> 0-unstable-2026-09-11
Date: Sun, 20 Sep 2026 17:04:15 +0000
Message-ID: <565289.patch.53165dacefbc@nixpkgs.nixlore.dev>
In-Reply-To: <565289@nixpkgs.nixlore.dev>
References: <565289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565289/commits/53165dacefbc51b865341edd5fc526e208deccd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pd777.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pd777.nix b/pkgs/by-name/li/libretroPackages/cores/pd777.nix
index fa27ae3bf448..3aab5d3466fa 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pd777.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pd777.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "pd777";
-  version = "0-unstable-2026-06-19";
+  version = "0-unstable-2026-09-11";
 
   src = fetchFromGitHub {
     owner = "mittonk";
     repo = "PD777";
-    rev = "118c8f893073f2e59eba6eb9fd1dd34d36318605";
-    hash = "sha256-j52fWDJ5V0+9IsFT2lhdrkNWe/oaUrGUsLiki84CRXM=";
+    rev = "331af5f53cc0ffbab90f915681c8dfe3a4cda0a2";
+    hash = "sha256-ceRYCWPmReGCrFy09Akm1PT642pA5CQSaQcvLGDIJxI=";
   };
 
   sourceRoot = "source/source/libretro";
