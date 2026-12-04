From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.same_cdi: 0-unstable-2026-09-26 -> 0-unstable-2026-11-25
Date: Fri, 04 Dec 2026 06:08:08 +0000
Message-ID: <597360.patch.727a15ff8fd9@nixpkgs.nixlore.dev>
In-Reply-To: <597360@nixpkgs.nixlore.dev>
References: <597360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597360/commits/727a15ff8fd9bf357b9eff31554c1a6b0c440dae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/same_cdi.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix b/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
index 69720578962d..5fe3390e959c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "same_cdi";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "same_cdi";
-    rev = "ff9bb99a50d518aef6d2add1c49b7c44447e3e78";
-    hash = "sha256-njOlXPMmfI408B5/aFKwg8Z9+FJvScxhnWOauvMnZao=";
+    rev = "5c1e80d85b26d0ef91ab279a290a5dd07a2dc0ef";
+    hash = "sha256-d/xsXZacHBgt7BPmvgVJefmM3LTxk1EhFHEk1bNxoMU=";
   };
 
   meta = {
