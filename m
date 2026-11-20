From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: 0.83.0 -> 0.84.2
Date: Fri, 20 Nov 2026 01:09:12 +0000
Message-ID: <590690.patch.9e0a89870ffe@nixpkgs.nixlore.dev>
In-Reply-To: <590690@nixpkgs.nixlore.dev>
References: <590690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590690/commits/9e0a89870ffe249205bfcdf40362baa8238cbbd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index e185acbddd32..1a2d0655e073 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pixi";
-  version = "0.83.0";
+  version = "0.84.2";
 
   src = fetchFromGitHub {
     owner = "prefix-dev";
     repo = "pixi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2jRqyS7NsH4fkw5IfDs+hwWzFYpW5kNGc3y49ly4e1w=";
+    hash = "sha256-zJc+4iuU3TeOkFoAUWlB3y+KpTz7zwQvNRQd0y1iXvc=";
   };
 
-  cargoHash = "sha256-vqcmIOkQ1qzIRd10bQ/9x4jEwJCYwQIgS6GX0j/g0wI=";
+  cargoHash = "sha256-zD0Rwa5mimOgOIQ8EyJRP11y3sFoA/s7Z5fZr3zTurE=";
 
   nativeBuildInputs = [
     pkg-config
