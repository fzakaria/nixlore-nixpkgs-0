From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] wusel: treefmt
Date: Sat, 12 Sep 2026 04:36:03 +0000
Message-ID: <562467.patch.17a626d36c39@nixpkgs.nixlore.dev>
In-Reply-To: <562467@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467/commits/17a626d36c39ab38eaf4428e63e5651703075e12
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/wusel.nix | 2 +-
 pkgs/by-name/wu/wusel/package.nix         | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/wusel.nix b/nixos/modules/services/desktops/wusel.nix
index e258f11d0252..333ab4197347 100644
--- a/nixos/modules/services/desktops/wusel.nix
+++ b/nixos/modules/services/desktops/wusel.nix
@@ -52,4 +52,4 @@ in
       in
       lib.listToAttrs (map mkInstance cfg.accounts);
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
index 49a070b80892..a5dea295a069 100644
--- a/pkgs/by-name/wu/wusel/package.nix
+++ b/pkgs/by-name/wu/wusel/package.nix
@@ -160,4 +160,3 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "wusel";
   };
 })
-
