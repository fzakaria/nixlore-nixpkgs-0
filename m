From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ppsspp: 0-unstable-2026-11-07 -> 0-unstable-2026-11-19
Date: Thu, 19 Nov 2026 17:40:09 +0000
Message-ID: <590530.patch.12fffd031480@nixpkgs.nixlore.dev>
In-Reply-To: <590530@nixpkgs.nixlore.dev>
References: <590530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590530/commits/12fffd0314802c728d7436c3ff608f3a356ad8f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/ppsspp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
index 68ed42a235bc..f1b521a2c750 100644
--- a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
@@ -13,13 +13,13 @@
 }:
 mkLibretroCore {
   core = "ppsspp";
-  version = "0-unstable-2026-11-07";
+  version = "0-unstable-2026-11-19";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "bc599a1fe215afb7711e62398935345def6496b3";
-    hash = "sha256-QYd5TeacZmwfI9q24YxtysSU01zvx55bosDCYxLJD2Q=";
+    rev = "c00851f34aa37bfe5f834481cbc77d7c646a01dc";
+    hash = "sha256-fgSneCi+YwjSlt8jtFpUA81i9XBCQyn3iGjzcut6aw0=";
     fetchSubmodules = true;
   };
 
