From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: 0.64.7 -> 0.64.8
Date: Thu, 10 Dec 2026 21:31:39 +0000
Message-ID: <600507.patch.e3fe207e13e5@nixpkgs.nixlore.dev>
In-Reply-To: <600507@nixpkgs.nixlore.dev>
References: <600507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600507/commits/e3fe207e13e5ac08c118c4dca8eb48c26de15659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftformat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index 72645a18f75b..457683148729 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -10,13 +10,13 @@
 
 swift.stdenv.mkDerivation (finalAttrs: {
   pname = "swiftformat";
-  version = "0.64.7";
+  version = "0.64.8";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
     rev = finalAttrs.version;
-    sha256 = "sha256-sLBhx1sfDxFdGX/QqG/bIFc3wdymCuKXnEDuIYsd4gI=";
+    sha256 = "sha256-E02yquFtoHsALB/vzpNmWUGlH+WxcX+Pdavfh+W8QQM=";
   };
 
   nativeBuildInputs = [
