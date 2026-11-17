From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wowup-cf: 2.25.4 -> 2.25.5
Date: Tue, 17 Nov 2026 15:55:28 +0000
Message-ID: <589564.patch.1cbfe40a26bb@nixpkgs.nixlore.dev>
In-Reply-To: <589564@nixpkgs.nixlore.dev>
References: <589564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589564/commits/1cbfe40a26bb8e35799710ee33a7964153742b3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wowup-cf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index 01ad848cca9d..fa2829521bf1 100644
--- a/pkgs/by-name/wo/wowup-cf/package.nix
+++ b/pkgs/by-name/wo/wowup-cf/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.25.4";
+  version = "2.25.5";
   pname = "wowup-cf";
 
   src = fetchurl {
     url = "https://github.com/WowUp/WowUp.CF/releases/download/v${version}/WowUp-CF-${version}.AppImage";
-    hash = "sha256-tKOFboaUo1wgLJ2xjLPOyqHrf8Do+oS0ZzL2fcs8Jc4=";
+    hash = "sha256-OHeSxDwTWd3DXmeBAAoG/w/Dj7VXhdwCmn2X9PE6SDk=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
