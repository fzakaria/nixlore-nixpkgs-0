From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uzdoom: change meta fields
Date: Sat, 29 Aug 2026 01:03:38 +0000
Message-ID: <557571.patch.73789b8cb535@nixpkgs.nixlore.dev>
In-Reply-To: <557571@nixpkgs.nixlore.dev>
References: <557571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557571/commits/73789b8cb5351d6552d2b74afe13914ec8b8452f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uz/uzdoom/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 13e6da866c04..54dc7e355e1c 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -105,8 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://github.com/UZDoom/UZDoom";
-    description = "Modder-friendly OpenGL and Vulkan source port based on the DOOM engine";
+    homepage = "https://zdoom.org";
+    changelog = "https://github.com/UZDoom/UZDoom/releases/tag/${finalAttrs.version}";
+    description = "Modern, feature-rich source port for the classic game DOOM";
     mainProgram = "uzdoom";
     longDescription = ''
       UZDoom is a feature centric port for all Doom engine games, based on
