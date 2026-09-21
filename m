From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-09-10 -> 0-unstable-2026-09-20
Date: Mon, 21 Sep 2026 16:07:27 +0000
Message-ID: <565596.patch.310edc4c3b16@nixpkgs.nixlore.dev>
In-Reply-To: <565596@nixpkgs.nixlore.dev>
References: <565596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565596/commits/310edc4c3b16276a9c6bd78f63bfe9d1136e1980
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 9719254d2678..30d8d2699269 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-09-10";
+  version = "0-unstable-2026-09-20";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "c65c845c8686c81698ffbd2fc9dfc5ccea5b32a1";
-    hash = "sha256-K1mHkL3kH8y/oGQoVGRwYXt5Xb/O3r+45+uvCYXyWpc=";
+    rev = "e86e1f6f421b1101e6f1dfdec1545ebe7cbba3ec";
+    hash = "sha256-oHTMnTF26yMsbvwQcazBwCn5AUz6n1uqRUVb/v8zaNY=";
   };
 
   makefile = "Makefile";
