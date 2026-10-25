From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce-fast: 0-unstable-2026-10-02 -> 0-unstable-2026-10-23
Date: Sun, 25 Oct 2026 08:15:19 +0000
Message-ID: <578658.patch.bf80cbf1f27c@nixpkgs.nixlore.dev>
In-Reply-To: <578658@nixpkgs.nixlore.dev>
References: <578658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578658/commits/bf80cbf1f27cf935aac4f13e9933de0b0c37fd20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index a82bbcb5c932..78189643abc4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-fast-libretro";
-    rev = "3f946f277aef3aa99a95551618bbcd1dd2bda0d9";
-    hash = "sha256-tr1uKJckzhnUctDZ+2jvYP6aN2D9dZR3orrbkbl24eQ=";
+    rev = "4eee99c451f85ebe66d1591de88b892015b23059";
+    hash = "sha256-cLNkrQ5d0llrCtswgbxCI2W1M7wJfK/bvnc0sPTxbuw=";
   };
 
   makefile = "Makefile";
