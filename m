From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpgate: enable package for darwin
Date: Mon, 22 Dec 2025 07:17:42 +0000
Message-ID: <473202.patch.b602679641a2@nixpkgs.nixlore.dev>
In-Reply-To: <473202@nixpkgs.nixlore.dev>
References: <473202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473202/commits/b602679641a2ba42d773d1c58cff005492aa52bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43b10981c5660f074cdb2b013dd2a443a6ad91a5)
---
 pkgs/by-name/wa/warpgate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index e3d5c44a3d5e..c48ec8265167 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage (
       description = "Smart SSH, HTTPS, MySQL and Postgres bastion that requires no additional client-side software";
       homepage = "https://warpgate.null.page";
       license = lib.licenses.asl20;
-      platforms = lib.platforms.linux;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
       mainProgram = "warpgate";
       maintainers = with lib.maintainers; [ alemonmk ];
     };
