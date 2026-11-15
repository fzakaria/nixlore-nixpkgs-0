From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootvine: 0.1.3 -> 0.1.4 https://codeberg.org/wvhulle/bootvine/compare/v0.1.3...v0.1.4
Date: Sun, 15 Nov 2026 14:00:19 +0000
Message-ID: <588607.patch.35ffa3f55880@nixpkgs.nixlore.dev>
In-Reply-To: <588607@nixpkgs.nixlore.dev>
References: <588607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588607/commits/35ffa3f558800d5fdcc7e06735cd0870e01f5bfa
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootvine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index 31f65ef538f9..096f58c60655 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootvine";
-  version = "0.1.3";
+  version = "0.1.4";
   __structuredAttrs = true;
 
   src = fetchFromGitea {
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "wvhulle";
     repo = "bootvine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WzqLbOcOokwn2XT62YdD3llWZbNhMl/STbJb2Yn2/pQ=";
+    hash = "sha256-47+MgKwFUErTiop+xab4F4AY0HqOZHCZy/OSoUo5Eqs=";
   };
 
-  cargoHash = "sha256-uoWys8kdGUZ3YeriNLsU8we/kSTvCswQkzdnhTIEtCY=";
+  cargoHash = "sha256-yUq+gUSFaDNlkEv8nEpKYFYMTSelunTEfQHnvFt1osY=";
 
   cargoBuildFlags = [
     "--bin"
