From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hopper: fix up the download URL
Date: Sun, 17 Aug 2025 15:09:30 +0000
Message-ID: <434494.patch.ce1fd2787e18@nixpkgs.nixlore.dev>
In-Reply-To: <434494@nixpkgs.nixlore.dev>
References: <434494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434494/commits/ce1fd2787e182238c900203912a561eb2db95730
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloads have moved from the `hopperv4` directory to the `public`
directory at some point.
---
 pkgs/development/tools/analysis/hopper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index b1d6101f9947..87cb1db9755a 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   rev = "v4";
 
   src = fetchurl {
-    url = "https://www.hopperapp.com/downloader/hopperv4/Hopper-${finalAttrs.rev}-${finalAttrs.version}-Linux-demo.pkg.tar.xz";
+    url = "https://www.hopperapp.com/downloader/public/Hopper-${finalAttrs.rev}-${finalAttrs.version}-Linux-demo.pkg.tar.xz";
     curlOptsList = [
       "--user-agent"
       "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36"
