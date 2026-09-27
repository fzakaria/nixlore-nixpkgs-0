From: "zirancumin" <zirancumin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.22.1 -> 4.22.4
Date: Sun, 27 Sep 2026 16:23:14 +0000
Message-ID: <567548.patch.3e78cd8a50df@nixpkgs.nixlore.dev>
In-Reply-To: <567548@nixpkgs.nixlore.dev>
References: <567548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567548/commits/3e78cd8a50df2c46a349bfd518b9a8105dd9c6e7
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 3191e1e86b15..1a3abe435ffa 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
 }:
 let
-  version = "4.22.1";
+  version = "4.22.4";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-pQeSaH72baUmpczERh0EtI6aZo+Z3Ifvm3BDwDHvwtY=";
+    hash = "sha256-bhz94sW+8NAtvDzAYX2xEpRKDM9GEGYDjVmlaNyMNtc=";
   };
 
   dontUnpack = true;
