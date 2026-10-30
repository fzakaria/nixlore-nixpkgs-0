From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] ente-desktop: remove yuka from maintainers
Date: Fri, 30 Oct 2026 23:31:15 +0000
Message-ID: <581187.patch.631d99dca0a3@nixpkgs.nixlore.dev>
In-Reply-To: <581187@nixpkgs.nixlore.dev>
References: <581187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581187/commits/631d99dca0a38cbceb085cdf5a086996b0efb5d3
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4e5e29081c2b5a7e1eda8d8bccca5a8d6f72a35)
---
 pkgs/by-name/en/ente-desktop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 1965d054f6eb..49f1133b9357 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -193,7 +193,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       pinpox
-      yuka
       Br1ght0ne
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
