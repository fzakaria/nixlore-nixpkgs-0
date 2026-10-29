From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.flycast: 0-unstable-2026-10-17 -> 0-unstable-2026-10-27
Date: Thu, 29 Oct 2026 18:32:42 +0000
Message-ID: <580631.patch.519485519d32@nixpkgs.nixlore.dev>
In-Reply-To: <580631@nixpkgs.nixlore.dev>
References: <580631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580631/commits/519485519d32ece79e40e30bb68b3355b42af23b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/flycast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/flycast.nix b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
index cecd7d10137a..0fcbde225089 100644
--- a/pkgs/by-name/li/libretroPackages/cores/flycast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/flycast.nix
@@ -8,13 +8,13 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "0-unstable-2026-10-17";
+  version = "0-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
-    rev = "6bb0fc3e18dac4b01694f488c7a71f5930e8a648";
-    hash = "sha256-eMODbgbTHS35iTTBGy6ldgILkvGVibQ/HvfZlXDxDLI=";
+    rev = "1b63c8a3677cc8eb1292863c4fe8fc8f94674fc8";
+    hash = "sha256-B99wtCuHJGtTj0bD24XzvGbUY0baaEUHrmZU2FNHStk=";
     fetchSubmodules = true;
   };
 
