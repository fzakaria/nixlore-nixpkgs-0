From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/59] wemeet: remove unused dependency
Date: Sat, 02 Aug 2025 07:02:19 +0000
Message-ID: <430298.patch.c32c678d6122@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/c32c678d612264f8844bf027be5bc70054f74e74
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be dropped with Qt5.
---
 pkgs/by-name/we/wemeet/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 2afddc259ab2..53f9dcc3522b 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -66,7 +66,6 @@ let
       libportal
       xdg-desktop-portal
       libsForQt5.qtwayland
-      libsForQt5.xwaylandvideobridge
       opencv4WithoutCuda
       pipewire
       xorg.libXdamage
