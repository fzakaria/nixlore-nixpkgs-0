From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtabmap: 0.24.2 -> 0.24.2-ios
Date: Thu, 05 Nov 2026 17:12:06 +0000
Message-ID: <583689.patch.ad344034cc21@nixpkgs.nixlore.dev>
In-Reply-To: <583689@nixpkgs.nixlore.dev>
References: <583689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583689/commits/ad344034cc21cd1c1c1216c166ebb0c4de04b082
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtabmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index bf9becb6e105..1c1bbee5449f 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -41,7 +41,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
-  version = "0.24.2";
+  version = "0.24.2-ios";
 
   outputs = [
     "out"
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "introlab";
     repo = "rtabmap";
     tag = finalAttrs.version;
-    hash = "sha256-ZpW3Dyr0CRsSpX+uW0HPFeh6DNKfkWvaDgzvqa+13iY=";
+    hash = "sha256-m8Zn0I/j3TZ612rmBofjk8i2zVMyrV20f/9RQp6gpmQ=";
   };
 
   postPatch =
