From: "Lampros Pitsillos" <hauahx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoppscotch: 25.9.1-0 -> 25.10.0-0
Date: Mon, 03 Nov 2025 04:06:56 +0000
Message-ID: <457977.patch.df4bc34af2d2@nixpkgs.nixlore.dev>
In-Reply-To: <457977@nixpkgs.nixlore.dev>
References: <457977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457977/commits/df4bc34af2d2a9558b0b578f9f8b72eba700020e
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hoppscotch/releases/compare/v25.9.1-0...v25.10.0-0

Changelog: https://github.com/hoppscotch/hoppscotch/releases/tag/2025.10.0
---
 pkgs/by-name/ho/hoppscotch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
index 121e3603bc0d..69b0539baa24 100644
--- a/pkgs/by-name/ho/hoppscotch/package.nix
+++ b/pkgs/by-name/ho/hoppscotch/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "hoppscotch";
-  version = "25.9.1-0";
+  version = "25.10.0-0";
 
   src =
     fetchurl
@@ -23,7 +23,7 @@ let
         };
         x86_64-linux = {
           url = "https://github.com/hoppscotch/releases/releases/download/v${version}/Hoppscotch_linux_x64.AppImage";
-          hash = "sha256-aW83wSbIV31sakiZxOaUd2QjxOwK2tcnaEMF9jrvrHg=";
+          hash = "sha256-gjg9DHPPsKLoiuKmbKkMO3gBO3uk71T7GdVrGe3ExGQ=";
         };
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
