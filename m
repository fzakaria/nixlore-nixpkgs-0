From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icestudio: 0.12-unstable-2025-08-19 -> 0.12-unstable-2025-12-06
Date: Fri, 12 Dec 2025 00:03:46 +0000
Message-ID: <470017.patch.f4e43cbe0e15@nixpkgs.nixlore.dev>
In-Reply-To: <470017@nixpkgs.nixlore.dev>
References: <470017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470017/commits/f4e43cbe0e1554f26503a2df3992d1591cabc721
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icestudio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index 190dce1b53d7..7f0c08d971a9 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -13,13 +13,13 @@
 
 let
   # Use unstable because it has improvements for finding python
-  version = "0.12-unstable-2025-08-19";
+  version = "0.12-unstable-2025-12-06";
 
   src = fetchFromGitHub {
     owner = "FPGAwars";
     repo = "icestudio";
-    rev = "8bc0391117bd3639881ed947e49e4cd37c199a95";
-    hash = "sha256-GWG6FvBiowgiW7MWKxCOivmDbb5YveZR6Nn3foLifwY=";
+    rev = "dcabb1fa0003763a00f81c7a566672bcfc095cc6";
+    hash = "sha256-SBsQTQiZICgmVW0YaptNHzClqed4kIE66F737IntGag=";
   };
 
   collection = fetchurl {
