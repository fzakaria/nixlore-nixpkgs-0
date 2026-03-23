From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pocket-casts: 0.11.1 -> 0.12.0
Date: Mon, 23 Mar 2026 10:47:02 +0000
Message-ID: <502513.patch.8fff7924a23a@nixpkgs.nixlore.dev>
In-Reply-To: <502513@nixpkgs.nixlore.dev>
References: <502513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502513/commits/8fff7924a23ad084542ff563395a6d2e30df8592
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FelicianoTech/pocket-casts-desktop-app/releases/tag/v0.12.0
(cherry picked from commit 3bfdb64f2c11f52177c4dacb378e31c3a7a5318f)
---
 pkgs/by-name/po/pocket-casts/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/pocket-casts/package.nix b/pkgs/by-name/po/pocket-casts/package.nix
index c82de4cc0b35..b547df3e40f2 100644
--- a/pkgs/by-name/po/pocket-casts/package.nix
+++ b/pkgs/by-name/po/pocket-casts/package.nix
@@ -5,23 +5,23 @@
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
-  electron_38,
+  electron_40,
 }:
 let
-  electron = electron_38;
+  electron = electron_40;
 in
 buildNpmPackage rec {
   pname = "pocket-casts";
-  version = "0.11.1";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "felicianotech";
     repo = "pocket-casts-desktop-app";
     rev = "v${version}";
-    hash = "sha256-UvsEyWYbohwzBPTbWjiQXQzwfEvqTEJAwbS6Oi6wtLg=";
+    hash = "sha256-SsPTNNxC5gXXDpwU7BWjY4+K1Ve3DnzxAYk1H2+VmK0=";
   };
 
-  npmDepsHash = "sha256-Yo/vK7wtjSTXKAtm/Xr9HUPRsE4V1c9AfqlD6hnkH/Q=";
+  npmDepsHash = "sha256-w4Y/RDmoWygowaQvnKiI37lwCBE5zdOtgkv6TM2qR9A=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
