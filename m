From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] dioxus-cli: drop xanderio as maintainer
Date: Fri, 26 Dec 2025 20:15:29 +0000
Message-ID: <474419.patch.6cafc340b247@nixpkgs.nixlore.dev>
In-Reply-To: <474419@nixpkgs.nixlore.dev>
References: <474419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474419/commits/6cafc340b247a6de283fcc7a9aae8acd0c1dce09
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4c495c889b59e26a377cae6f6f231d38446ca8d)
---
 pkgs/by-name/di/dioxus-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index c31e86165e6e..7e9e3d194958 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -74,7 +74,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     maintainers = with lib.maintainers; [
-      xanderio
       cathalmullan
     ];
     platforms = lib.platforms.all;
