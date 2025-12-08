From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] knot-resolver_5: fix eval when using extraFeatures
Date: Mon, 08 Dec 2025 01:32:55 +0000
Message-ID: <468844.patch.9b85faabe840@nixpkgs.nixlore.dev>
In-Reply-To: <468844@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844/commits/9b85faabe84079e8b558494809375a685608cdf8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c7b26a2fdd0ef30704268e12cbb66f98b6a08a1)
---
 pkgs/by-name/kn/knot-resolver_5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kn/knot-resolver_5/package.nix b/pkgs/by-name/kn/knot-resolver_5/package.nix
index 20d8e1c5494f..c9bb50152554 100644
--- a/pkgs/by-name/kn/knot-resolver_5/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_5/package.nix
@@ -168,7 +168,7 @@ let
         ];
         preferLocalBuild = true;
         allowSubstitutes = false;
-        inherit (unwrapped) meta;
+        inherit (unwrapped) version meta;
       }
       (
         ''
