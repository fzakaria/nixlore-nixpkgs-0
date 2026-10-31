From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlink: 0.1.2 -> 0.1.3
Date: Sat, 31 Oct 2026 08:30:08 +0000
Message-ID: <581303.patch.5dcfbec1d5f9@nixpkgs.nixlore.dev>
In-Reply-To: <581303@nixpkgs.nixlore.dev>
References: <581303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581303/commits/5dcfbec1d5f928e1f470aa9cda53975e8f362090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlink/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
index 2174adafb86a..e7cb956a5062 100644
--- a/pkgs/by-name/wl/wlink/package.nix
+++ b/pkgs/by-name/wl/wlink/package.nix
@@ -13,14 +13,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wlink";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-kxjUDh+A4X+jddgBfrJSaVRjxo805EvJHaASElv8yKc=";
+    hash = "sha256-bFbwsBdhOOqGqd2jQ5n/g5Zx0Io9JRlz4zHgxWbaCfk=";
   };
 
-  cargoHash = "sha256-GKtoGmK2Y3qmwAhlSk42iqvPd2qFXhcu4GBDGnVBxVo=";
+  cargoHash = "sha256-GtvZZrZOj2Rw3ZUOHrSW+kBkU97lQtU7SpIujfAVwTI=";
 
   nativeBuildInputs = [
     pkg-config
