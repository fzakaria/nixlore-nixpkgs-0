From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: 2.7.3.0 -> 2.10.1.0
Date: Tue, 03 Nov 2026 16:06:25 +0000
Message-ID: <582732.patch.aac2ce077093@nixpkgs.nixlore.dev>
In-Reply-To: <582732@nixpkgs.nixlore.dev>
References: <582732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582732/commits/aac2ce07709382fee70eb06dc3c4b645662ea42e
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 45ca493b8dc2..781d4d65215e 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -11,15 +11,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raycast";
-  version = "2.7.3.0";
+  version = "2.10.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     name = "Raycast.dmg";
-    url = "https://x-r2.raycast-releases.com/Raycast_2.7.3.0_758e1a8dbb_arm64.dmg";
-    hash = "sha256-7b20Mc93W48NTOm/68d+YwXQLTPFJfBdEfrKFztihuw=";
+    url = "https://x-r2.raycast-releases.com/Raycast_2.10.1.0_563d899ebb_arm64.dmg";
+    hash = "sha256-tjTPKzF/FmcreBZzSV3XkLKVMAlRKd9Qkbumw8e9u/0=";
   };
 
   dontPatch = true;
