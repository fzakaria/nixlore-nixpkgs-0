From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer: 6.3.0 -> 6.3.1
Date: Tue, 24 Nov 2026 08:28:34 +0000
Message-ID: <592479.patch.e53a63011974@nixpkgs.nixlore.dev>
In-Reply-To: <592479@nixpkgs.nixlore.dev>
References: <592479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592479/commits/e53a6301197447de7f310524fccaf925881695d7
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vrana/adminer/compare/v6.3.0...v6.3.1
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
