From: "Jan Braun" <git@keksgesicht.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyq: add dependency to fix clipboard saving on wayland
Date: Tue, 16 Dec 2025 16:50:20 +0000
Message-ID: <471405.patch.a8956371cb07@nixpkgs.nixlore.dev>
In-Reply-To: <471405@nixpkgs.nixlore.dev>
References: <471405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471405/commits/a8956371cb07fe60d0489bef0566e11c41594879
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/copyq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
index d0f69520f4cc..0cd34a41b4e8 100644
--- a/pkgs/applications/misc/copyq/default.nix
+++ b/pkgs/applications/misc/copyq/default.nix
@@ -13,6 +13,7 @@
   libXtst,
   qtwayland,
   wayland,
+  wayland-scanner,
   pkg-config,
   wrapQtAppsHook,
   kdePackages,
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     libXtst
     qtwayland
     wayland
+    wayland-scanner
     kdePackages.kconfig
     kdePackages.kstatusnotifieritem
     kdePackages.knotifications
