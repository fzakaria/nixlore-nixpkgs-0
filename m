From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tuigreet: add NotAShelf as maintainer
Date: Fri, 21 Aug 2026 02:44:38 +0000
Message-ID: <554907.patch.d9fc5456a91e@nixpkgs.nixlore.dev>
In-Reply-To: <554907@nixpkgs.nixlore.dev>
References: <554907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554907/commits/d9fc5456a91e0db44f3ee42f6acf843174fc2eaf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b219f76d6b44b45bff9af3bfcacbe7da0d70ba92)
---
 pkgs/by-name/tu/tuigreet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
index 1106b5ea22ea..c87161a5f337 100644
--- a/pkgs/by-name/tu/tuigreet/package.nix
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/apognu/tuigreet/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
+      NotAShelf
       antoineco
     ];
     platforms = lib.platforms.linux;
