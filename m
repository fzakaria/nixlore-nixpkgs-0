From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2026-09-26 -> 0-unstable-2026-10-17
Date: Tue, 06 Oct 2026 11:58:30 +0000
Message-ID: <570854.patch.b2c2e9763be6@nixpkgs.nixlore.dev>
In-Reply-To: <570854@nixpkgs.nixlore.dev>
References: <570854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570854/commits/b2c2e9763be6ddcde33200d24e2f9b9dc6c316a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index a758fb5aa5ba..cecd7d10137a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-10-17";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "ea087b9140ff5a3b1809e090da0f8d644ee2db95";
-    hash = "sha256-jZBnVX4x9v5hEpK7gzZTk9Qs2EeVqREQle57kPjuWUE=";
+    rev = "6bb0fc3e18dac4b01694f488c7a71f5930e8a648";
+    hash = "sha256-eMODbgbTHS35iTTBGy6ldgILkvGVibQ/HvfZlXDxDLI=";
     fetchSubmodules = true;
   };
 
