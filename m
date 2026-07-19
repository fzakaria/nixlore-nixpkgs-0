From: "Cyril Dettling" <cyril.dettling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] aeroflare: apply review suggestion for description
Date: Sun, 19 Jul 2026 18:01:37 +0000
Message-ID: <543567.patch.6b3703f42412@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/6b3703f42412f974374cadd3d992a379d1e1126d
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Horu <73709188+HigherOrderLogic@users.noreply.github.com>
---
 pkgs/by-name/ae/aeroflare/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
index f7e9f8f6f312..bf0af20d4289 100644
--- a/pkgs/by-name/ae/aeroflare/package.nix
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
 
   meta = with lib; {
-    description = "The OCI-based Nix-Binary-Cache written in Go";
+    description = "OCI-based Nix-Binary-Cache written in Go";
     homepage = "https://github.com/itzemoji/aeroflare";
     changelog = "https://github.com/itzemoji/aeroflare/blob/v${finalAttrs.version}/CHANGELOG.md";
     platforms = platforms.unix;
