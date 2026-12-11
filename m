From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: 2.10.1.0 -> 2.16.1.0
Date: Fri, 11 Dec 2026 07:29:35 +0000
Message-ID: <600650.patch.8d7fb0c468ec@nixpkgs.nixlore.dev>
In-Reply-To: <600650@nixpkgs.nixlore.dev>
References: <600650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600650/commits/8d7fb0c468ec87f3dae580f88bba9e3c8141562b
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 781d4d65215e..8b82dddb168c 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -11,15 +11,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raycast";
-  version = "2.10.1.0";
+  version = "2.16.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     name = "Raycast.dmg";
-    url = "https://x-r2.raycast-releases.com/Raycast_2.10.1.0_563d899ebb_arm64.dmg";
-    hash = "sha256-tjTPKzF/FmcreBZzSV3XkLKVMAlRKd9Qkbumw8e9u/0=";
+    url = "https://x-r2.raycast-releases.com/Raycast_2.16.1.0_4204709591_arm64.dmg";
+    hash = "sha256-K3DjthRkAQgqYWSQR/PdrEQL6AZFIRVslmB12JQpoD0=";
   };
 
   dontPatch = true;
