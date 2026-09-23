From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gpsp: 0-unstable-2026-08-25 -> 0-unstable-2026-09-19
Date: Wed, 23 Sep 2026 13:15:59 +0000
Message-ID: <566190.patch.caac2ee13090@nixpkgs.nixlore.dev>
In-Reply-To: <566190@nixpkgs.nixlore.dev>
References: <566190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566190/commits/caac2ee130907f4583bedfdd2cd0a70e1c27808d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gpsp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gpsp.nix b/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
index 7d9f40dd54db..fe4c57a1f933 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gpsp.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gpsp";
-  version = "0-unstable-2026-08-25";
+  version = "0-unstable-2026-09-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gpsp";
-    rev = "8d268a6bb2cd799f8f2791ebb544a7ef550cfc6f";
-    hash = "sha256-BWRDdFiWD4yO3YfNwhkV+tHcNXb6luaE5TD9jcJwvA0=";
+    rev = "5819380c2ffb0900219d700a382ee68c464ebb99";
+    hash = "sha256-WAvYHs4YlGm5pTwFdbuZihewCnUlsrbABqV+9YnRNi8=";
   };
 
   makefile = "Makefile";
