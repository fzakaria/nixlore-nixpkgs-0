From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio: 2.3.0 -> 2.4.0
Date: Sat, 15 Aug 2026 10:41:16 +0000
Message-ID: <552945.patch.7ae3773fc50b@nixpkgs.nixlore.dev>
In-Reply-To: <552945@nixpkgs.nixlore.dev>
References: <552945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552945/commits/7ae3773fc50b5d2171c398ec8dac4e5e32968df5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 7cfc813cc26b..50d2807cf4a7 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcdio";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "libcdio";
     repo = "libcdio";
     tag = finalAttrs.version;
-    hash = "sha256-NZj6sMIhBORh2ZBs/WGI4BYri1REog4ovUug1t5p8Y8=";
+    hash = "sha256-BzV86qnIOvhTJiNZ54zW1u3oXhDyNMsIKDdfNGBWLes=";
   };
 
   env = lib.optionalAttrs stdenv.hostPlatform.is32bit {
