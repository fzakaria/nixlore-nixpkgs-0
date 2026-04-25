From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhttpd: 0-unstable-2025-12-24 -> 0-unstable-2026-10-10
Date: Sat, 25 Apr 2026 14:10:52 +0000
Message-ID: <513382.patch.cfc592840e5d@nixpkgs.nixlore.dev>
In-Reply-To: <513382@nixpkgs.nixlore.dev>
References: <513382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513382/commits/cfc592840e5de1766ce7e3c6ab7b10dfb50c1bfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uh/uhttpd/package.nix b/pkgs/by-name/uh/uhttpd/package.nix
index 3c02e8ec259a..b7988af60504 100644
--- a/pkgs/by-name/uh/uhttpd/package.nix
+++ b/pkgs/by-name/uh/uhttpd/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhttpd";
-  version = "0-unstable-2025-12-24";
+  version = "0-unstable-2026-10-10";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/uhttpd.git";
-    rev = "506e24987b97fbc866005bfb71316bd63601a1ef";
-    hash = "sha256-x5hbbEcyxWhCjjqiHvAxvI1eHewqRlXuAGqXNw+c4sA=";
+    rev = "7a06a9d5623af115d21a415866d85e7e903dcba5";
+    hash = "sha256-6RE2iJxvR/BgBOadiM4i+sw69Hmn2MpYHGH5Np0dQ7I=";
   };
 
   nativeBuildInputs = [
