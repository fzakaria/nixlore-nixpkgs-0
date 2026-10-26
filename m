From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttl: 0.23.0 -> 0.24.1
Date: Mon, 26 Oct 2026 20:17:44 +0000
Message-ID: <579376.patch.ed0188c7e028@nixpkgs.nixlore.dev>
In-Reply-To: <579376@nixpkgs.nixlore.dev>
References: <579376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579376/commits/ed0188c7e0288d56e86ea41651e0ff47562a0807
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
index 6991970b58b2..8f5fd689bf7e 100644
--- a/pkgs/by-name/tt/ttl/package.nix
+++ b/pkgs/by-name/tt/ttl/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ttl";
-  version = "0.23.0";
+  version = "0.24.1";
 
   src = fetchFromGitHub {
     owner = "lance0";
     repo = "ttl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Te/VJiTEWJbePrCBeb+qB58fDI7qCxB1zWRh1XE2D7E=";
+    hash = "sha256-8gvr0qQ14gjbOfBhgio1P0Xr6kW2rgDzik3Jv8iHAHs=";
   };
 
-  cargoHash = "sha256-UusMvTNy6htfzDxjL3J6lPBvmgUiXokFyo975o6Rc+A=";
+  cargoHash = "sha256-Pu+BV+CfhH6LjuxYesdzyA+ttoFAdM0QkF/nyIHlLVw=";
 
   nativeBuildInputs = [
     installShellFiles
