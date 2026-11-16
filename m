From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.22.17 -> 5.0.0
Date: Mon, 16 Nov 2026 12:23:12 +0000
Message-ID: <588989.patch.a85eeebcb407@nixpkgs.nixlore.dev>
In-Reply-To: <588989@nixpkgs.nixlore.dev>
References: <588989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588989/commits/a85eeebcb407c6e4211ca555f25dff7e5c4149dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index d6e8c808081b..ed6613ae9f1c 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
 }:
 let
-  version = "4.22.17";
+  version = "5.0.0";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-Zf7tuhy58gb5BnuYWJO99sJExdiD4T7WQCImAX35q2Q=";
+    hash = "sha256-FC8VF+o5z/vEomqGAaxWJYBr/ni9Q3M3u9E+e3vBsOQ=";
   };
 
   dontUnpack = true;
