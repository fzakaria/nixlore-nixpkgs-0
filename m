From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termius: fix #438763
Date: Sun, 31 Aug 2025 09:12:01 +0000
Message-ID: <438835.patch.71d4f71cbdbe@nixpkgs.nixlore.dev>
In-Reply-To: <438835@nixpkgs.nixlore.dev>
References: <438835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438835/commits/71d4f71cbdbe87d1c2bd07ab7b0e69ab1470600f
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termius/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/termius/package.nix b/pkgs/by-name/te/termius/package.nix
index 66c858c97602..8ed3f8939cab 100644
--- a/pkgs/by-name/te/termius/package.nix
+++ b/pkgs/by-name/te/termius/package.nix
@@ -12,6 +12,7 @@
   udev,
   wrapGAppsHook3,
   writeScript,
+  sqlite,
 }:
 
 stdenv.mkDerivation rec {
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libsecret
     libgbm
+    sqlite
   ];
 
   unpackPhase = ''
