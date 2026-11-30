From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: 0.84.2 -> 0.85.0
Date: Mon, 30 Nov 2026 19:42:27 +0000
Message-ID: <595754.patch.c380e2a8aeef@nixpkgs.nixlore.dev>
In-Reply-To: <595754@nixpkgs.nixlore.dev>
References: <595754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595754/commits/c380e2a8aeef8eb4d93dda99bc77fcca9d7dc2ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 1a2d0655e073..9ac7ebf4f96f 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pixi";
-  version = "0.84.2";
+  version = "0.85.0";
 
   src = fetchFromGitHub {
     owner = "prefix-dev";
     repo = "pixi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zJc+4iuU3TeOkFoAUWlB3y+KpTz7zwQvNRQd0y1iXvc=";
+    hash = "sha256-Bni+fOrJuLTUKPFKMaNKbI/rbSk6GujtdGJwcCaUWJA=";
   };
 
-  cargoHash = "sha256-zD0Rwa5mimOgOIQ8EyJRP11y3sFoA/s7Z5fZr3zTurE=";
+  cargoHash = "sha256-KPgvrCy5kFTAj+qbQoHP8mPNDEbjbA6h8Yj7If1X1AQ=";
 
   nativeBuildInputs = [
     pkg-config
