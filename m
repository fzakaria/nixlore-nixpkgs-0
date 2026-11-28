From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.jollycv: 0-unstable-2026-04-02 -> 0-unstable-2026-09-11
Date: Sat, 28 Nov 2026 00:41:50 +0000
Message-ID: <594408.patch.ef4fe2965399@nixpkgs.nixlore.dev>
In-Reply-To: <594408@nixpkgs.nixlore.dev>
References: <594408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594408/commits/ef4fe2965399658406355a7bb705d520dd975e7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/jollycv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/jollycv.nix b/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
index 54447e1e5eac..f535eee85b88 100644
--- a/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "jollycv";
-  version = "0-unstable-2026-04-02";
+  version = "0-unstable-2026-09-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "jollycv";
-    rev = "9ceb88e4370b2e04a597b03a9ffe4551c899d6c2";
-    hash = "sha256-r0qqv6MipTJecCxxrSs0ptNT0hsWrdwuzdbyZQ5U1jU=";
+    rev = "2790d59c7194d29e83f8603ffd7e9da17f11575e";
+    hash = "sha256-jPIlvy77zdTTeaEdFVdzKwGQIf9ipvZqK8u9r4QwFtQ=";
   };
 
   sourceRoot = "source/libretro";
