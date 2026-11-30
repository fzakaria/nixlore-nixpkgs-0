From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ppsspp: 0-unstable-2026-11-19 -> 0-unstable-2026-11-30
Date: Mon, 30 Nov 2026 16:57:11 +0000
Message-ID: <595668.patch.5cdbde88ceca@nixpkgs.nixlore.dev>
In-Reply-To: <595668@nixpkgs.nixlore.dev>
References: <595668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595668/commits/5cdbde88cecaba5362a9e5e09546e780e220a71a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/ppsspp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
index f1b521a2c750..59107760f131 100644
--- a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
@@ -13,13 +13,13 @@
 }:
 mkLibretroCore {
   core = "ppsspp";
-  version = "0-unstable-2026-11-19";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "c00851f34aa37bfe5f834481cbc77d7c646a01dc";
-    hash = "sha256-fgSneCi+YwjSlt8jtFpUA81i9XBCQyn3iGjzcut6aw0=";
+    rev = "9e430c9729d2c0db6aeb0563d662a6f2c5a7a209";
+    hash = "sha256-esHw345Pyf7qKPbEmL8iwU8RFVQvpCJuBxmc4KRO17Y=";
     fetchSubmodules = true;
   };
 
