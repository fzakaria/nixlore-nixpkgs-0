From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ppsspp: 0-unstable-2026-10-26 -> 0-unstable-2026-11-07
Date: Sat, 07 Nov 2026 10:07:59 +0000
Message-ID: <584363.patch.79d0c590477d@nixpkgs.nixlore.dev>
In-Reply-To: <584363@nixpkgs.nixlore.dev>
References: <584363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584363/commits/79d0c590477db1b49c03f40d644593869d942989
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/ppsspp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
index 25bbba3e01d6..9bd5a6e92351 100644
--- a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
@@ -13,13 +13,13 @@
 }:
 mkLibretroCore {
   core = "ppsspp";
-  version = "0-unstable-2026-10-26";
+  version = "0-unstable-2026-11-07";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "e77f0e46b8f0c1e0da99297728d7c940efa3b5f6";
-    hash = "sha256-lIJy/nboFrl9VApPQrPsIHfRzxSW0Pv8JtP1Q2qGBek=";
+    rev = "bc599a1fe215afb7711e62398935345def6496b3";
+    hash = "sha256-QYd5TeacZmwfI9q24YxtysSU01zvx55bosDCYxLJD2Q=";
     fetchSubmodules = true;
   };
 
