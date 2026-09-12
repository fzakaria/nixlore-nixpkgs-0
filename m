From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mesen-s: 0-unstable-2026-04-20 -> 0-unstable-2026-08-23
Date: Sat, 12 Sep 2026 00:38:41 +0000
Message-ID: <562435.patch.1f61332622a2@nixpkgs.nixlore.dev>
In-Reply-To: <562435@nixpkgs.nixlore.dev>
References: <562435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562435/commits/1f61332622a21f7103bddeab096a717124a6bcaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mesen-s.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mesen-s.nix b/pkgs/by-name/li/libretroPackages/cores/mesen-s.nix
index b79ae5541466..65aff8ffc800 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mesen-s.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mesen-s.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mesen-s";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mesen-s";
-    rev = "1d475abd174d16ecb1fb030961ff26076ab51ee6";
-    hash = "sha256-JSXkh6OyclYl3X/sJLRZsb5sdbSfanbJAKlhaFFjSrI=";
+    rev = "9e4fdeb9b336470bc96beb8765b2e79c86a2da1e";
+    hash = "sha256-caK9Zo/2E7qFsNDEVd+rangnNCM4uA/7s6bQzeGb6D4=";
   };
 
   makefile = "Makefile";
