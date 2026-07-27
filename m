From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: remove unused input
Date: Mon, 27 Jul 2026 17:18:41 +0000
Message-ID: <546368.patch.fb44a1454966@nixpkgs.nixlore.dev>
In-Reply-To: <546368@nixpkgs.nixlore.dev>
References: <546368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546368/commits/fb44a14549664658bc53b25be0f4a73d7689a573
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused since its introduction; presumably a mistake.

Fixes: fefc9af5ddf3 ("xdg-desktop-portal: move to by-name")
---
 pkgs/by-name/xd/xdg-desktop-portal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal/package.nix b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
index 32c369a0e4a6..680c0e283a3c 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
@@ -28,7 +28,6 @@
   gst_all_1,
   libgudev,
   umockdev,
-  zynaddsubfx,
   replaceVars,
   enableGeoLocation ? true,
   enableSystemd ? true,
