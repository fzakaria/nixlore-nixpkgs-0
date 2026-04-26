From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/44] osmscout-server: drop kirigami2 dependency
Date: Sun, 26 Apr 2026 12:57:01 +0000
Message-ID: <513691.patch.2164dfb80b67@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/2164dfb80b67cc3189aafdfb2d5fe36f7da298bb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmscout-server/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmscout-server/package.nix b/pkgs/by-name/os/osmscout-server/package.nix
index c35fde3b12b1..1d25bed26056 100644
--- a/pkgs/by-name/os/osmscout-server/package.nix
+++ b/pkgs/by-name/os/osmscout-server/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libsForQt5.kirigami2
     libsForQt5.qtquickcontrols2
     libsForQt5.qtlocation
     valhalla
@@ -69,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qmakeFlags = [
-    "SCOUT_FLAVOR=kirigami" # Choose to build the kirigami UI variant
+    "SCOUT_FLAVOR=qtcontrols"
     "CONFIG+=disable_mapnik" # Disable the optional mapnik backend
   ];
 
