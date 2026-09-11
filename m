From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackwhere: 0.3.2 -> 0.4.0
Date: Fri, 11 Sep 2026 12:33:00 +0000
Message-ID: <562275.patch.e83aaa2ac1a9@nixpkgs.nixlore.dev>
In-Reply-To: <562275@nixpkgs.nixlore.dev>
References: <562275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562275/commits/e83aaa2ac1a98cbb6ffd22e4934f8ee36dae86fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackwhere/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stackwhere/package.nix b/pkgs/by-name/st/stackwhere/package.nix
index e16b7beec313..603ccc05b591 100644
--- a/pkgs/by-name/st/stackwhere/package.nix
+++ b/pkgs/by-name/st/stackwhere/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "stackwhere";
-  version = "0.3.2";
+  version = "0.4.0";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "cilium";
     repo = "stackwhere";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g1CnWA8WNRHaGXMm+Ksi3AnkFJCy9/bjQbhYjrOlu1M=";
+    hash = "sha256-Ofg0ibDG7QI5eESvKl1U8SNq8567aSo79/Iiuj2UaoM=";
   };
 
   vendorHash = "sha256-J2X1uTkRtmdmo8Fxxql6Nu84F6MarWHFTopavUPL+RU=";
