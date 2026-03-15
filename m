From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vulkan-caps-viewer: add maintainer niklaskorz
Date: Sun, 15 Mar 2026 15:13:53 +0000
Message-ID: <500097.patch.87f75aa5c77f@nixpkgs.nixlore.dev>
In-Reply-To: <500097@nixpkgs.nixlore.dev>
References: <500097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500097/commits/87f75aa5c77f7d417870f2c12258f026f3c179c7
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-caps-viewer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
index 343bac772af3..97aa395e7692 100644
--- a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
+++ b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://vulkan.gpuinfo.org/";
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ pedrohlc ];
+    maintainers = with lib.maintainers; [
+      pedrohlc
+      niklaskorz
+    ];
     changelog = "https://github.com/SaschaWillems/VulkanCapsViewer/releases/tag/${finalAttrs.version}";
   };
 })
