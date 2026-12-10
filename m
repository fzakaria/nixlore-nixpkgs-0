From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcov: 43 -> 44
Date: Thu, 10 Dec 2026 09:04:22 +0000
Message-ID: <600242.patch.8e97f8275edd@nixpkgs.nixlore.dev>
In-Reply-To: <600242@nixpkgs.nixlore.dev>
References: <600242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600242/commits/8e97f8275edd018685e2436d23f37b71d26fc83c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kc/kcov/package.nix b/pkgs/by-name/kc/kcov/package.nix
index 9a6bd030a7a6..b6f83e597ef5 100644
--- a/pkgs/by-name/kc/kcov/package.nix
+++ b/pkgs/by-name/kc/kcov/package.nix
@@ -17,13 +17,13 @@
 let
   self = stdenv.mkDerivation rec {
     pname = "kcov";
-    version = "43";
+    version = "44";
 
     src = fetchFromGitHub {
       owner = "SimonKagstrom";
       repo = "kcov";
       rev = "v${version}";
-      sha256 = "sha256-hRJYuHNSXyRoUDBF/yIPXPcBBxZoTO5cgoB2tBhKPwY=";
+      sha256 = "sha256-t3LKh2WVKbqS6GUnD3Uij+XEOHHwRWc/NpVGs1Q4HPE=";
     };
 
     preConfigure = "patchShebangs src/bin-to-c-source.py";
