From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gpsp: 0-unstable-2026-08-20 -> 0-unstable-2026-08-25
Date: Wed, 02 Sep 2026 10:46:32 +0000
Message-ID: <559090.patch.5c69b3dddcd7@nixpkgs.nixlore.dev>
In-Reply-To: <559090@nixpkgs.nixlore.dev>
References: <559090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559090/commits/5c69b3dddcd720f2c1a3fa015195d417490e74bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gpsp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gpsp.nix b/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
index 3b7799b43503..7d9f40dd54db 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gpsp";
-  version = "0-unstable-2026-08-20";
+  version = "0-unstable-2026-08-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gpsp";
-    rev = "6b12231f03591e60deea389f7a122e594db61388";
-    hash = "sha256-fbKK6wsC+G0u6rWwqPsHSAtF9eAeTRn52Z1/aUhmqm8=";
+    rev = "8d268a6bb2cd799f8f2791ebb544a7ef550cfc6f";
+    hash = "sha256-BWRDdFiWD4yO3YfNwhkV+tHcNXb6luaE5TD9jcJwvA0=";
   };
 
   makefile = "Makefile";
