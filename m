From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-09-25 -> 0-unstable-2026-10-24
Date: Tue, 13 Oct 2026 02:52:28 +0000
Message-ID: <573458.patch.28da7dcc5b80@nixpkgs.nixlore.dev>
In-Reply-To: <573458@nixpkgs.nixlore.dev>
References: <573458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573458/commits/28da7dcc5b80383fe4818750fab3e5e5e9a1a0e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 2ea27930768f..80eef53ff8ee 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-09-25";
+  version = "0-unstable-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "36db8267e443a1ddfe4fabc0a3d42ec2b2332cb4";
-    hash = "sha256-g3x/ViAbvYMOmkLX1yVM8McfssBZZUou0KIl0dmzHX0=";
+    rev = "9a7c60328a94a5a8947c01d7e6efef0a33475b54";
+    hash = "sha256-SXQwHfEEYu0C/6XEQV7ooLVtEXVSc6dCg3lUqCyyUsA=";
   };
 
   makefile = "Makefile";
