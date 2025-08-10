From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuba: 0.10.0 -> 0.10.1
Date: Sun, 10 Aug 2025 14:18:00 +0000
Message-ID: <432534.patch.83f5f0e44e60@nixpkgs.nixlore.dev>
In-Reply-To: <432534@nixpkgs.nixlore.dev>
References: <432534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432534/commits/83f5f0e44e60cfb6297b710b8f919381692e80ee
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GeopJr/Tuba/compare/v0.10.0...v0.10.1

Changelog: https://github.com/GeopJr/Tuba/releases/tag/v0.10.1
---
 pkgs/by-name/tu/tuba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
index 71f7a5893875..81a566154812 100644
--- a/pkgs/by-name/tu/tuba/package.nix
+++ b/pkgs/by-name/tu/tuba/package.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tuba";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "GeopJr";
     repo = "Tuba";
     rev = "v${version}";
-    hash = "sha256-q+AwtmvLf0AFrCK2YlRFrrXakULHLh749TV/iwapIlw=";
+    hash = "sha256-t1L1TP1G6jr/jjhBYelidobzHSrjupgus19T+cMdj0I=";
   };
 
   nativeBuildInputs = [
