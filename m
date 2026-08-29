From: "wrench-exile-legacy" <user@wrench-exile-legacy.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ente-desktop: add wrench-exile-legacy to maintainers
Date: Sat, 29 Aug 2026 19:22:06 +0000
Message-ID: <557792.patch.83010f8b19c5@nixpkgs.nixlore.dev>
In-Reply-To: <557792@nixpkgs.nixlore.dev>
References: <557792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557792/commits/83010f8b19c540c9554fadcb138822fe3b36cd16
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index e1558e269cac..8776eed1aedd 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -173,6 +173,7 @@ buildNpmPackage (finalAttrs: {
       pinpox
       yuka
       Br1ght0ne
+      wrench-exile-legacy
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
