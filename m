From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty-themes: 0-unstable-2026-11-05 -> 0-unstable-2026-11-30
Date: Sat, 21 Nov 2026 02:10:57 +0000
Message-ID: <591126.patch.fa12f940c076@nixpkgs.nixlore.dev>
In-Reply-To: <591126@nixpkgs.nixlore.dev>
References: <591126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591126/commits/fa12f940c076c401ffd0a2731c769919c55409d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty-themes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitty-themes/package.nix b/pkgs/by-name/ki/kitty-themes/package.nix
index 04d4df548eb1..eabebd92f9a2 100644
--- a/pkgs/by-name/ki/kitty-themes/package.nix
+++ b/pkgs/by-name/ki/kitty-themes/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "kitty-themes";
-  version = "0-unstable-2026-11-05";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "kitty-themes";
-    rev = "2c03004345b5ef42d5b78fb6273c8622223922e4";
-    hash = "sha256-qcisEN6OI68s0s36Xh716r+GjTViIF1Ih3RpyEa3vvo=";
+    rev = "c8ce2ba380ee442bb6eaebf381dc95b6e2c58508";
+    hash = "sha256-09fONHk8hWcHLy0XlsOZrJTyl4z7Pw2ehPsHi6cDqtQ=";
   };
 
   dontConfigure = true;
