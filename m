From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uhttpd: 0-unstable-2026-10-10 -> 0-unstable-2026-10-19
Date: Sat, 31 Oct 2026 21:28:11 +0000
Message-ID: <581546.patch.f25fdaf431ea@nixpkgs.nixlore.dev>
In-Reply-To: <581546@nixpkgs.nixlore.dev>
References: <581546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581546/commits/f25fdaf431ea9bf03712182b0ea24fed24e6a326
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73dfdbb910acf00618721b2e1ae24152b257771b)
---
 pkgs/by-name/uh/uhttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uh/uhttpd/package.nix b/pkgs/by-name/uh/uhttpd/package.nix
index b7988af60504..7ba2008f6b2b 100644
--- a/pkgs/by-name/uh/uhttpd/package.nix
+++ b/pkgs/by-name/uh/uhttpd/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhttpd";
-  version = "0-unstable-2026-10-10";
+  version = "0-unstable-2026-10-19";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/uhttpd.git";
-    rev = "7a06a9d5623af115d21a415866d85e7e903dcba5";
-    hash = "sha256-6RE2iJxvR/BgBOadiM4i+sw69Hmn2MpYHGH5Np0dQ7I=";
+    rev = "ca796d7dec5697a2d1a7a42be79677f239b64282";
+    hash = "sha256-jt1VLq+561y1k8uyChUwT2/TA/1iZYK8GgPi+i+5dUU=";
   };
 
   nativeBuildInputs = [
