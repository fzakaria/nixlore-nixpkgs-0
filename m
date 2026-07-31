From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] warpgate: add changelog
Date: Fri, 31 Jul 2026 22:18:03 +0000
Message-ID: <547912.patch.2379374bb145@nixpkgs.nixlore.dev>
In-Reply-To: <547912@nixpkgs.nixlore.dev>
References: <547912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547912/commits/2379374bb1452c9f316ecbd17aa0cfd2ec961b62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c39657284dc5ca5c38ab8504a98cddf6998b3e6)
---
 pkgs/by-name/wa/warpgate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index c4b7f235f543..0dd6e82729d5 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -81,6 +81,7 @@ rustPlatform.buildRustPackage (
     meta = {
       description = "Smart SSH, HTTPS, MySQL and Postgres bastion that requires no additional client-side software";
       homepage = "https://warpgate.null.page";
+      changelog = "https://github.com/warp-tech/warpgate/releases/tag/v${finalAttrs.version}";
       license = lib.licenses.asl20;
       platforms = lib.platforms.linux ++ lib.platforms.darwin;
       mainProgram = "warpgate";
