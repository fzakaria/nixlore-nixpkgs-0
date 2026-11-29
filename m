From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.74.1719 -> 2.75.1727
Date: Sun, 29 Nov 2026 05:57:07 +0000
Message-ID: <594903.patch.3221046fd59a@nixpkgs.nixlore.dev>
In-Reply-To: <594903@nixpkgs.nixlore.dev>
References: <594903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594903/commits/3221046fd59a7ccb3b94b7b438dde81c527ee05d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index bd0d630ec5f6..c1917b69fb24 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.74.1719";
+  version = "2.75.1727";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-r5/CeKL6WcUW7BCF1dUCB4OwAiRwAqOV34h7mz3qySc=";
+    hash = "sha256-8ZAKUAkoVPwfErikKJrAcMDvLlsSI/Yse/Ae5WpW3Xo=";
   };
 
   dontConfigure = true;
