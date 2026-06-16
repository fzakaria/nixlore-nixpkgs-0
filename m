From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-symbols: 4.0.0-unstable-2026-06-05 -> 4.0.0-unstable-2026-06-12
Date: Tue, 16 Jun 2026 11:09:31 +0000
Message-ID: <532285.patch.10af96ef760f@nixpkgs.nixlore.dev>
In-Reply-To: <532285@nixpkgs.nixlore.dev>
References: <532285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532285/commits/10af96ef760fbbec794d667a4c908ba6aef893d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/material-symbols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/material-symbols/package.nix b/pkgs/by-name/ma/material-symbols/package.nix
index 9fec0f1f675e..e6cf43b8c55a 100644
--- a/pkgs/by-name/ma/material-symbols/package.nix
+++ b/pkgs/by-name/ma/material-symbols/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "material-symbols";
-  version = "4.0.0-unstable-2026-06-05";
+  version = "4.0.0-unstable-2026-06-12";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "material-design-icons";
-    rev = "27aa4d49e4fabcb2a7f3acc86d205d33b159fad3";
-    hash = "sha256-l8uXZZZ0rtQIYiEua8xmpuacLiR8hVjclAyc9dUI8z8=";
+    rev = "5d5d1fdd5476f3df3749e9fb872e32021ec7a750";
+    hash = "sha256-e0bxJpehssgnxigSgPt9qxMrKRZcvlVDyLu5DY6MkTA=";
     sparseCheckout = [ "variablefont" ];
   };
 
