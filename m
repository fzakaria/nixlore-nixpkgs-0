From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluemap: 5.29 -> 5.30
Date: Thu, 03 Dec 2026 02:37:31 +0000
Message-ID: <596892.patch.90304823162b@nixpkgs.nixlore.dev>
In-Reply-To: <596892@nixpkgs.nixlore.dev>
References: <596892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596892/commits/90304823162b0681f9108957b45755ee72220ccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluemap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluemap/package.nix b/pkgs/by-name/bl/bluemap/package.nix
index d238cc989cdf..33c38a6e6cd4 100644
--- a/pkgs/by-name/bl/bluemap/package.nix
+++ b/pkgs/by-name/bl/bluemap/package.nix
@@ -10,11 +10,11 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "bluemap";
-  version = "5.29";
+  version = "5.30";
 
   src = fetchurl {
     url = "https://github.com/BlueMap-Minecraft/BlueMap/releases/download/v${version}/BlueMap-${version}-cli.jar";
-    hash = "sha256-6DB2f6Y2S1K5MQ+1mFCOvefuxevoNgqYniQNmRr4mjo=";
+    hash = "sha256-YtGuaUCZU1W0/oVESAaGH3kFGUv+A9P+lHSIx2NNJBw=";
   };
 
   dontUnpack = true;
