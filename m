From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-10-01 -> 0-unstable-2026-10-15
Date: Thu, 15 Oct 2026 03:27:15 +0000
Message-ID: <574233.patch.476ab32d1fe9@nixpkgs.nixlore.dev>
In-Reply-To: <574233@nixpkgs.nixlore.dev>
References: <574233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574233/commits/476ab32d1fe9edf8d04eed68ed71157339eaea3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index e6b5f7be7436..15409e361bca 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-10-01";
+  version = "0-unstable-2026-10-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "f073a5af73503e782ae2e01dc84d7904028e5203";
-    hash = "sha256-dj/NPGmoM7NFHW+EjKIw+dRPvuUAR7JiAHA3ywsQcik=";
+    rev = "c5233bcb5897e5abd7a7edbd1de6b88af3489350";
+    hash = "sha256-JmiaEfHBXpBDEsmcDZs4SWEcB/UdbtbM6WTa/uRo2Kg=";
   };
 
   makefile = "Makefile";
