From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.3.308 -> 4.3.352
Date: Wed, 25 Nov 2026 18:58:42 +0000
Message-ID: <593232.patch.090a1a44dbd9@nixpkgs.nixlore.dev>
In-Reply-To: <593232@nixpkgs.nixlore.dev>
References: <593232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593232/commits/090a1a44dbd979e6f706c158d7f4f6bb3cf99a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index c1175b1f8abd..2a9d92e52a7c 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -14,23 +14,23 @@
 }:
 let
   pname = "beeper";
-  version = "4.3.308";
+  version = "4.3.352";
 
   inherit (stdenv.hostPlatform) system;
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-      hash = "sha256-FX4WkDO5XyiDW96v96zFI+yTBEDdRO5rweJIyFyHZkY=";
+      hash = "sha256-tkL4PXCNTknEpdHnSdhsXlzO141tC31ak3yX66dV4Eg=";
     };
     aarch64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64.AppImage";
-      hash = "sha256-wcexL4kldbPF4n1lMkczcInmvbVCwkzMlgZ6NlVXRQg=";
+      hash = "sha256-O6ZTCfkL1dTvv0E1v1rtQT+6jLpK6Lerr77v+DB4gno=";
     };
     aarch64-darwin = fetchurl {
       # Zip unpacks cleanly with unzip; the download API redirects to a .dmg.
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64-mac.zip";
-      hash = "sha256-qEI0St4NhzjJ2zQ6b0mb6gBBhKIpLQMO6cY844y1lEE=";
+      hash = "sha256-+ojDim7K9AsyCzcogOvtLLr9mn/5e+We+pW7Po5AJSQ=";
     };
   };
 
