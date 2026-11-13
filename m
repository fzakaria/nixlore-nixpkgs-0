From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.3.264 -> 4.3.308
Date: Fri, 13 Nov 2026 14:01:52 +0000
Message-ID: <587693.patch.03260989002f@nixpkgs.nixlore.dev>
In-Reply-To: <587693@nixpkgs.nixlore.dev>
References: <587693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587693/commits/03260989002f10554dc7ce70eb14217d68559470
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index e5a754f3957e..c1175b1f8abd 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -14,23 +14,23 @@
 }:
 let
   pname = "beeper";
-  version = "4.3.264";
+  version = "4.3.308";
 
   inherit (stdenv.hostPlatform) system;
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-      hash = "sha256-OZ7kzSteILDX2VA5RIGQqYtpmKdWSFQBScTl28zjBVE=";
+      hash = "sha256-FX4WkDO5XyiDW96v96zFI+yTBEDdRO5rweJIyFyHZkY=";
     };
     aarch64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64.AppImage";
-      hash = "sha256-/14idUucavAbRG9eTmVv/q9f7+s35Gk5pCMGX4l9NUg=";
+      hash = "sha256-wcexL4kldbPF4n1lMkczcInmvbVCwkzMlgZ6NlVXRQg=";
     };
     aarch64-darwin = fetchurl {
       # Zip unpacks cleanly with unzip; the download API redirects to a .dmg.
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64-mac.zip";
-      hash = "sha256-d+fJtEIBGVP7IRsNx3pZ/fN9qtiq1nzgELKrzFQ0Y0M=";
+      hash = "sha256-qEI0St4NhzjJ2zQ6b0mb6gBBhKIpLQMO6cY844y1lEE=";
     };
   };
 
