From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmeters: 1.17.1 -> 1.18.0
Date: Thu, 19 Nov 2026 15:30:27 +0000
Message-ID: <590498.patch.34adb2f65f3a@nixpkgs.nixlore.dev>
In-Reply-To: <590498@nixpkgs.nixlore.dev>
References: <590498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590498/commits/34adb2f65f3abe3d698fbd3952f56d486b04d163
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmeters/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openmeters/package.nix b/pkgs/by-name/op/openmeters/package.nix
index 6991e392681e..dbdc14ed215f 100644
--- a/pkgs/by-name/op/openmeters/package.nix
+++ b/pkgs/by-name/op/openmeters/package.nix
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openmeters";
-  version = "1.17.1";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "httpsworldview";
     repo = "openmeters";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MPAf01SKZ8X721G6nzYba+AJAyqGYAn0BnF2i4g2qds=";
+    hash = "sha256-55It9Y9y2NOdzkRDgSNVt0cd61J4TZiqK8OVIQy6WAs=";
   };
 
-  cargoHash = "sha256-pgO/wrjr3JXVSr4bzQqPAD5V7dYMVcZM3Hm0olF4EF8=";
+  cargoHash = "sha256-LYUp7+/igkKlNDcLIVZEvqKVirfxTu4CbWF7Nd7aheM=";
 
   nativeBuildInputs = [
     pkg-config
