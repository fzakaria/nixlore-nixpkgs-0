From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: 0-unstable-2026-10-29 -> 0-unstable-2026-11-24
Date: Thu, 26 Nov 2026 22:00:07 +0000
Message-ID: <593878.patch.f8e9a74a7c5c@nixpkgs.nixlore.dev>
In-Reply-To: <593878@nixpkgs.nixlore.dev>
References: <593878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593878/commits/f8e9a74a7c5c1b4c0f4d4cdf13bd5df222c2c8c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index 3cc8b1a2eb16..7f2a336bf520 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alacritty-theme";
-  version = "0-unstable-2026-10-29";
+  version = "0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "95615789c5eddee1c5407a520cd9959a86fa4716";
-    hash = "sha256-2csu0UVt5o8lVp6YO4A7Va35QV4ZqkMd3JZSNBus1hk=";
+    rev = "52d05307d64d988e16678f98f876b54592c2777f";
+    hash = "sha256-WNdnDzBte/FNN1y9eiY4ZBdfWaAdc0xX1VnVPPGWpGM=";
     sparseCheckout = [ "themes" ];
   };
 
