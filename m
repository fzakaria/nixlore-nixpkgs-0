From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rssguard: use default CMAKE_BUILD_TYPE
Date: Sat, 29 Aug 2026 22:02:07 +0000
Message-ID: <557833.patch.b43bb9b83dff@nixpkgs.nixlore.dev>
In-Reply-To: <557833@nixpkgs.nixlore.dev>
References: <557833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557833/commits/b43bb9b83dff3cc96fea199f249a27a6c601df85
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part-of: #427019
---
 pkgs/by-name/rs/rssguard/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 7a81947d0d2d..481135aeb245 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -32,9 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook4
     qt6.wrapQtAppsHook
   ];
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "\"Release\"")
-  ];
 
   dontWrapGApps = true;
 
