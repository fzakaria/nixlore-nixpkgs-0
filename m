From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] vulkan-loader: 1.4.350.0 -> 1.4.357.0
Date: Thu, 06 Aug 2026 12:55:29 +0000
Message-ID: <549867.patch.707ceb31f5dc@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/707ceb31f5dcb085fceb0a22977673aba0917d7e
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/Vulkan-Loader/compare/vulkan-sdk-1.4.350.0...vulkan-sdk-1.4.357.0
---
 pkgs/by-name/vu/vulkan-loader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index 3987debfef12..ceecfa9ea58f 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-loader";
-  version = "1.4.350.0";
+  version = "1.4.357.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Loader";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-jgibBetbMpqRJ+OJpJgNxgC6phECewNqtla9CCJj56U=";
+    hash = "sha256-sPv3pA/oclV75CuxsYeIAZ6zH3C6FPmhdI0+djxRExk=";
   };
 
   patches = [ ./fix-pkgconfig.patch ];
