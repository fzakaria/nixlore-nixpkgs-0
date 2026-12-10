From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer: 6.3.0 -> 6.3.1
Date: Thu, 10 Dec 2026 00:25:37 +0000
Message-ID: <600108.patch.9f5e1c662b94@nixpkgs.nixlore.dev>
In-Reply-To: <600108@nixpkgs.nixlore.dev>
References: <600108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600108/commits/9f5e1c662b94ac0f8c1682a7bd6bb0c868f5ac80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vrana/adminer/compare/v6.3.0...v6.3.1
(cherry picked from commit e53a6301197447de7f310524fccaf925881695d7)
---
 pkgs/by-name/ad/adminer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index 38317a1463e5..ce20bc1b8221 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adminer";
-  version = "6.3.0";
+  version = "6.3.1";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
     url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
-    hash = "sha256-EebiRCrhqKsalcYy7/WCc65BKch72CJM4o3R7uAc3U8=";
+    hash = "sha256-QR/oifyH5JOmyZrs0O0OWkgr1yt87GFLQLZqBlz2OWo=";
   };
 
   nativeBuildInputs = [
