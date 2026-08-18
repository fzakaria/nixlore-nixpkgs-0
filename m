From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] palemoon-bin: 34.3.2 -> 34.3.2.1
Date: Tue, 18 Aug 2026 20:51:11 +0000
Message-ID: <554061.patch.fbe03d3c0c86@nixpkgs.nixlore.dev>
In-Reply-To: <554061@nixpkgs.nixlore.dev>
References: <554061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554061/commits/fbe03d3c0c868a00aea025f8b8371f8c8bb77ee2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a27d4027eb2d926cb6d9ef6096b0123b48f9829)
---
 pkgs/by-name/pa/palemoon-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/palemoon-bin/package.nix b/pkgs/by-name/pa/palemoon-bin/package.nix
index 74a1c54ca8c3..181ba7f2bc08 100644
--- a/pkgs/by-name/pa/palemoon-bin/package.nix
+++ b/pkgs/by-name/pa/palemoon-bin/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "palemoon-bin";
-  version = "34.3.2";
+  version = "34.3.2.1";
 
   src = finalAttrs.passthru.sources."gtk${if withGTK3 then "3" else "2"}";
 
@@ -171,11 +171,11 @@ stdenv.mkDerivation (finalAttrs: {
       {
         gtk3 = fetchzip {
           urls = urlRegionVariants "gtk3";
-          hash = "sha256-zTkIluGSnbpPJGkVGiXKYBGBrOVbbEnarmlW4zKC+cQ=";
+          hash = "sha256-IjD3En6qNMeUWe4sX5eb2Y76pMlWDv/NOuQr3uKluiE=";
         };
         gtk2 = fetchzip {
           urls = urlRegionVariants "gtk2";
-          hash = "sha256-xZDD9cMsgy8NZQnbCzQyCxOnU5S7BPW2NBDfyUmh3EQ=";
+          hash = "sha256-o0vsOw1yxWURckqoq2rb9Acl6IyYenunEuy7Trb8VmM=";
         };
       };
 
