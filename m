From: "quasigod" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-crosshair: 1.0-unstable-2024-05-09 -> 0.1.0-unstable-2025-11-04; add license
Date: Wed, 05 Nov 2025 16:26:12 +0000
Message-ID: <458870.patch.9ffef856f0fe@nixpkgs.nixlore.dev>
In-Reply-To: <458870@nixpkgs.nixlore.dev>
References: <458870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458870/commits/9ffef856f0fe8567d998e0765c17bcc4b332dc58
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-crosshair/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wl/wl-crosshair/package.nix b/pkgs/by-name/wl/wl-crosshair/package.nix
index 33c70fa9ac72..18ac04bc90c9 100644
--- a/pkgs/by-name/wl/wl-crosshair/package.nix
+++ b/pkgs/by-name/wl/wl-crosshair/package.nix
@@ -6,13 +6,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "wl-crosshair";
-  version = "0.1.0-unstable-2024-05-09";
+  version = "0.1.0-unstable-2025-11-04";
 
   src = fetchFromGitHub {
     owner = "lelgenio";
     repo = "wl-crosshair";
-    rev = "39b716cf410a1b45006f50f32f8d63de5c43aedb";
-    hash = "sha256-q5key9BWJjJQqECrhflso9ZTzULBeScvromo0S4fjqE=";
+    rev = "233b6db7b39c80a92ac116c4ef4d88de4b49cbce";
+    hash = "sha256-KfieW/NePLvh/5sEpoPW2jkaETSAeEFZsz8580YwbBE=";
   };
 
   cargoHash = "sha256-34K8Vjb7MrB8WGGLase+GnN2bUDuAnvU6VWRV1k+ZYM=";
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Crosshair overlay for wlroots compositor";
     homepage = "https://github.com/lelgenio/wl-crosshair";
-    license = lib.licenses.unfree; # didn't found a license
+    license = lib.licenses.mit;
     mainProgram = "wl-crosshair";
     maintainers = with lib.maintainers; [ Guanran928 ];
     platforms = lib.platforms.linux;
