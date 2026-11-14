From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] libretro.sameduck: 0-unstable-2026-04-20 -> 0-unstable-2026-09-04
Date: Sat, 14 Nov 2026 01:43:37 +0000
Message-ID: <587931.patch.e8623422bdb7@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/e8623422bdb77e3e45fdd0bbd70035419356dea2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/sameduck.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/sameduck.nix b/pkgs/by-name/li/libretroPackages/cores/sameduck.nix
index 11d1a822afed..96f63521af6a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/sameduck.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/sameduck.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "sameduck";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "sameduck";
-    rev = "f0286ee9d6c44950d9a442463ffdb1ff014a5d5b";
-    hash = "sha256-R7nay5yuxTlxbVbI0UYnzpQvPXwMJt+8hCnC90/dkR0=";
+    rev = "040e19c379f00dae10afe0eb0c1b2b019b985bbe";
+    hash = "sha256-bt89cRhdDl3JLbTiQGKKUJXGnq0P+KZIQddmMMqiiSw=";
   };
 
   extraNativeBuildInputs = [
