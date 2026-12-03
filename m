From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedroid: 1.9.1 -> 1.9.2
Date: Thu, 03 Dec 2026 06:27:17 +0000
Message-ID: <596927.patch.6a466fa9b4a7@nixpkgs.nixlore.dev>
In-Reply-To: <596927@nixpkgs.nixlore.dev>
References: <596927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596927/commits/6a466fa9b4a7032931869af33816f90f944e01cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedroid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freedroid/package.nix b/pkgs/by-name/fr/freedroid/package.nix
index d7710ab2c6ab..0378e99a96d3 100644
--- a/pkgs/by-name/fr/freedroid/package.nix
+++ b/pkgs/by-name/fr/freedroid/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "freedroid";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "ReinhardPrix";
     repo = "FreedroidClassic";
     tag = "freedroid-${version}-sdl2-port";
-    hash = "sha256-4w4d0hJEEZItLZLaujrFDgPDYSZxKz9tkE1S95dnkh8=";
+    hash = "sha256-hUWYp82AbR0NqBU0oAuzVEW/ooHxzRcsZG2cjvExg6g=";
   };
 
   nativeBuildInputs = [
