From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] draco: update maintainers
Date: Thu, 04 Sep 2025 06:54:39 +0000
Message-ID: <440070.patch.4f5c50df5581@nixpkgs.nixlore.dev>
In-Reply-To: <440070@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070/commits/4f5c50df55816520f124ef1a388778729c0a82bc
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/draco/package.nix  | 4 +++-
 pkgs/by-name/dr/draco/tinygltf.nix | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/draco/package.nix b/pkgs/by-name/dr/draco/package.nix
index 06d9cc5f4223..796b3a3f20e8 100644
--- a/pkgs/by-name/dr/draco/package.nix
+++ b/pkgs/by-name/dr/draco/package.nix
@@ -70,7 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://google.github.io/draco/";
     changelog = "https://github.com/google/draco/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jansol ];
+    maintainers = with lib.maintainers; [
+      yzx9
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/dr/draco/tinygltf.nix b/pkgs/by-name/dr/draco/tinygltf.nix
index 035cb6d56103..4a3ea6e52b6b 100644
--- a/pkgs/by-name/dr/draco/tinygltf.nix
+++ b/pkgs/by-name/dr/draco/tinygltf.nix
@@ -22,7 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Header only C++11 tiny glTF 2.0 library";
     homepage = "https://github.com/syoyo/tinygltf";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jansol ];
+    maintainers = with lib.maintainers; [
+      yzx9
+    ];
     platforms = lib.platforms.all;
   };
 })
