From: "santoshxshrestha" <santoshxshrestha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nightdiamond-cursors: update src santoshxshrestha -> vimlinuz
Date: Sat, 14 Mar 2026 12:43:41 +0000
Message-ID: <499817.patch.0216859f40a0@nixpkgs.nixlore.dev>
In-Reply-To: <499817@nixpkgs.nixlore.dev>
References: <499817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499817/commits/0216859f40a05e5e048933880096b122f7e22323
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nightdiamond-cursors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nightdiamond-cursors/package.nix b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
index 4ef2eef09e1d..c7e0c8c409e1 100644
--- a/pkgs/by-name/ni/nightdiamond-cursors/package.nix
+++ b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation {
   version = "0-unstable-2025-09-23";
 
   src = fetchFromGitHub {
-    owner = "santoshxshrestha";
+    owner = "vimlinuz";
     repo = "NightDiamond-cursors";
     rev = "3ff3c0486430a4901b4d5cbbee87a370aa2b8ce9";
     hash = "sha256-huruHo5w7Qrte1+nIiz+P1xPNDGrv5/eByHwaSlZYwQ=";
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://github.com/santoshxshrestha/NightDiamond-cursors";
+    homepage = "https://github.com/vimlinuz/NightDiamond-cursors";
     description = "NightDiamond cursor themes";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
