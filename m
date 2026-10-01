From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-09-20 -> 0-unstable-2026-09-25
Date: Thu, 01 Oct 2026 18:17:43 +0000
Message-ID: <569113.patch.8a9cd834728e@nixpkgs.nixlore.dev>
In-Reply-To: <569113@nixpkgs.nixlore.dev>
References: <569113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569113/commits/8a9cd834728e330f83250886a84c66c77b29de11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 30d8d2699269..2ea27930768f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-09-20";
+  version = "0-unstable-2026-09-25";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "e86e1f6f421b1101e6f1dfdec1545ebe7cbba3ec";
-    hash = "sha256-oHTMnTF26yMsbvwQcazBwCn5AUz6n1uqRUVb/v8zaNY=";
+    rev = "36db8267e443a1ddfe4fabc0a3d42ec2b2332cb4";
+    hash = "sha256-g3x/ViAbvYMOmkLX1yVM8McfssBZZUou0KIl0dmzHX0=";
   };
 
   makefile = "Makefile";
