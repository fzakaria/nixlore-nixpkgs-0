From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vulkan-caps-viewer: fix license
Date: Sun, 15 Mar 2026 15:13:51 +0000
Message-ID: <500097.patch.aae42ce3c3f9@nixpkgs.nixlore.dev>
In-Reply-To: <500097@nixpkgs.nixlore.dev>
References: <500097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500097/commits/aae42ce3c3f9c26bb6aa97342cff9876413fc0f6
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package incorrectly stated GPLv2 as license.
The actual license is LGPLv3:
https://github.com/SaschaWillems/VulkanCapsViewer/commit/c41956d23f08bf29f122c1c194404d588bc1d8fc
---
 pkgs/by-name/vu/vulkan-caps-viewer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
index bfaf01b1620e..9629882c0b16 100644
--- a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
+++ b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://vulkan.gpuinfo.org/";
     platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ pedrohlc ];
     changelog = "https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/${version}";
   };
