From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: 2.15.0 -> 2.16.0
Date: Thu, 19 Nov 2026 10:30:23 +0000
Message-ID: <590327.patch.a2c3f2dfbef3@nixpkgs.nixlore.dev>
In-Reply-To: <590327@nixpkgs.nixlore.dev>
References: <590327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590327/commits/a2c3f2dfbef3194a752505d9f876dc6ec028c5e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacetimedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 7644fa986780..594c1fb6fb81 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -19,20 +19,20 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "2.15.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C007eKzhLcVoLoYvPBzmFe42bKsDhBX8+OaQiwpQRpY=";
+    hash = "sha256-6qCaTzYSqAIYyEpN0IPmR9Kp6OxxLITuzUiIXcvP7CM=";
   };
 
   cargoPatches = [
     ./update-git2.patch
   ];
 
-  cargoHash = "sha256-XUjTuLsbwf8p6xgtYruVzR1rzx+pFbjYVyutgpazuwA=";
+  cargoHash = "sha256-dz1WD6yCCl9zsivZBvUs5Dp8LJPgMfY7bExBz8LV0dg=";
 
   postPatch = ''
     substituteInPlace crates/cli/src/schema_extract/tests.rs \
