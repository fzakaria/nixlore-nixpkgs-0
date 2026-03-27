From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud-desktop: add meta.platforms
Date: Fri, 27 Mar 2026 08:40:55 +0000
Message-ID: <503991.patch.592482ab237d@nixpkgs.nixlore.dev>
In-Reply-To: <503991@nixpkgs.nixlore.dev>
References: <503991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503991/commits/592482ab237dfb7eea11bdaf6fdf6239ef68ff95
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has builds for linux and darwin listed
on their CI workflows and releases page:

https://github.com/opencloud-eu/desktop/blob/7bfda0bc787c6f740d869f9fd92eb55c53934618/.github/workflows/main.yml
https://github.com/opencloud-eu/desktop/releases/tag/v3.0.3
---
 pkgs/by-name/op/opencloud-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
index f0efe95d9d94..c981f99787a2 100644
--- a/pkgs/by-name/op/opencloud-desktop/package.nix
+++ b/pkgs/by-name/op/opencloud-desktop/package.nix
@@ -50,5 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://opencloud.eu/en";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.FKouhai ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
