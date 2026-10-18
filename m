From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-symbols: 4.0.0-unstable-2026-10-02 -> 4.0.0-unstable-2026-10-23
Date: Sun, 18 Oct 2026 18:03:51 +0000
Message-ID: <575688.patch.ada3ae8602ee@nixpkgs.nixlore.dev>
In-Reply-To: <575688@nixpkgs.nixlore.dev>
References: <575688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575688/commits/ada3ae8602eec840c171a50175985a7b68553357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-symbols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/material-symbols/package.nix b/pkgs/by-name/ma/material-symbols/package.nix
index 6b61b99c9c21..261978612a28 100644
--- a/pkgs/by-name/ma/material-symbols/package.nix
+++ b/pkgs/by-name/ma/material-symbols/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "material-symbols";
-  version = "4.0.0-unstable-2026-10-02";
+  version = "4.0.0-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "material-design-icons";
-    rev = "737e3324305806514d7909874fa1818ae1808232";
-    hash = "sha256-Zogmx2CEqXjlCP4ActsfMAspy9xjlgLcLViWF+4izcA=";
+    rev = "10ecc14790612ca8fd164e3f4ffe9c16fc50d5b7";
+    hash = "sha256-MmElYjJLMbxqeCHyzPUg5U/VF3/DlwOZiymyHm0IiYU=";
     sparseCheckout = [ "variablefont" ];
   };
 
