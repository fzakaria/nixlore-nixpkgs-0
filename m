From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minilibx: 0-unstable-2026-04-16 -> 0-unstable-2026-05-15
Date: Tue, 19 May 2026 07:55:30 +0000
Message-ID: <521854.patch.c4947b1c6d62@nixpkgs.nixlore.dev>
In-Reply-To: <521854@nixpkgs.nixlore.dev>
References: <521854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521854/commits/c4947b1c6d62a7b6b28e2050536462f9e18a85ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minilibx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minilibx/package.nix b/pkgs/by-name/mi/minilibx/package.nix
index 00e3e21eaad8..99df735260a0 100644
--- a/pkgs/by-name/mi/minilibx/package.nix
+++ b/pkgs/by-name/mi/minilibx/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "minilibx";
-  version = "0-unstable-2026-04-16";
+  version = "0-unstable-2026-05-15";
 
   src = fetchFromGitHub {
     owner = "42Paris";
     repo = "minilibx-linux";
-    rev = "a0ce07ba22460ee66e62b6c56d60b33946aeb13d";
-    hash = "sha256-LyFCmuGXAAv7O9jrmfeIVeYoi7d1Mdw6e8u2Z0/yO4s=";
+    rev = "b8de9b411818f2e56dd2f4f23c5aa9bffc18a612";
+    hash = "sha256-LTZeVxa4NdGOai/GIrhPbWwXO7Vj7ct/gexeC81IvDw=";
   };
 
   outputs = [
