From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vaultwarden: 1.37.4 -> 1.37.5
Date: Fri, 06 Nov 2026 07:48:54 +0000
Message-ID: <583905.patch.b59c6b933f2e@nixpkgs.nixlore.dev>
In-Reply-To: <583905@nixpkgs.nixlore.dev>
References: <583905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583905/commits/b59c6b933f2e6c92cea27826a4f14a7cfbcf83cc
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dani-garcia/vaultwarden/compare/1.37.4...1.37.5

Changelog: https://github.com/dani-garcia/vaultwarden/releases/tag/1.37.5
(cherry picked from commit 224e5a3d70c79442a94d16352f55fb28f0025744)
---
 pkgs/by-name/va/vaultwarden/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
index f97999f2623d..a0f9fde792ff 100644
--- a/pkgs/by-name/va/vaultwarden/package.nix
+++ b/pkgs/by-name/va/vaultwarden/package.nix
@@ -20,16 +20,16 @@ in
 
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vaultwarden";
-  version = "1.37.4";
+  version = "1.37.5";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "vaultwarden";
     tag = finalAttrs.version;
-    hash = "sha256-zwcFtx08e5zl9TtHSPf5yyF83rRTbLF9TPfH+LU4+Ck=";
+    hash = "sha256-7r4vTThc98coMIOxPA61X/A8pLiAfPVJxJlWQY8yELw=";
   };
 
-  cargoHash = "sha256-xnqJwz0n/Ru+/lisbeUTeVXXT63E6c+91qSkAtl9tMw=";
+  cargoHash = "sha256-onyxPAt3bVsF9Zj0Z+rnXoUA0NQLabYxxGqzhnVHz/E=";
 
   # used for "Server Installed" version in admin panel
   env.VW_VERSION = finalAttrs.version;
