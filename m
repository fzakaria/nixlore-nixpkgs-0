From: "kulczwoj" <kulczwoj.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixinsight: 1.9.6-20261119 -> 1.9.6-20261207
Date: Thu, 10 Dec 2026 07:19:03 +0000
Message-ID: <600196.patch.9dc610f7342e@nixpkgs.nixlore.dev>
In-Reply-To: <600196@nixpkgs.nixlore.dev>
References: <600196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600196/commits/9dc610f7342ed66cbdf485bc18f6e15403b49d11
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index 091fea8ae645..1f5a5140c546 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.6-20261119";
+  version = "1.9.6-20261207";
 
   src = requireFile {
     name = "PI-linux-x64-gpu-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-ObpOms9uXwyC2ANZADEZ6kCWoHdgySfwkqdAUwTmmOA=";
+    hash = "sha256-QFJloNE3LIgO372AxmCXYtxldXsT7ULR/pbtRrkuu1w=";
   };
 
   nativeBuildInputs = [
