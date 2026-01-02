From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_picat:_3.8#7_=E2=86=92_3.9#4?=
Date: Fri, 02 Jan 2026 05:37:23 +0000
Message-ID: <476128.patch.b2acdc06d531@nixpkgs.nixlore.dev>
In-Reply-To: <476128@nixpkgs.nixlore.dev>
References: <476128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476128/commits/b2acdc06d531894db964e943ac4b6e1c5a1df392
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/pi/picat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picat/package.nix b/pkgs/by-name/pi/picat/package.nix
index 6d6ce810b6b3..9686bb196c47 100644
--- a/pkgs/by-name/pi/picat/package.nix
+++ b/pkgs/by-name/pi/picat/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "picat";
-  version = "3.8#7";
+  version = "3.9#4";
 
   src = fetchurl {
-    url = "https://picat-lang.org/download/picat387_src.tar.gz";
-    hash = "sha256-H+aFmagdb7jU4LZCYrNPa4ZWVB1ziiJHrUe4b1ImWks=";
+    url = "https://picat-lang.org/download/picat394_src.tar.gz";
+    hash = "sha256-dAYiV2zG2Z01qBshsqORL9oR2NvNnRavvGSDaOEJdDk=";
   };
 
   patches = [
