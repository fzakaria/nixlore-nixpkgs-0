From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mrrescue: 1.02d -> 1.02d-unstable-2018-08-18
Date: Wed, 01 Oct 2025 18:25:06 +0000
Message-ID: <447801.patch.8209f9b9b4f7@nixpkgs.nixlore.dev>
In-Reply-To: <447801@nixpkgs.nixlore.dev>
References: <447801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447801/commits/8209f9b9b4f76bcfcc2d7ab2b1d315da067a349c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/games/mrrescue/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/mrrescue/default.nix b/pkgs/games/mrrescue/default.nix
index 77212984874b..68669ec75c11 100644
--- a/pkgs/games/mrrescue/default.nix
+++ b/pkgs/games/mrrescue/default.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "mrrescue";
-  version = "1.02d";
+  version = "1.02d-unstable-2018-08-18";
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/mrrescue.png";
@@ -38,8 +38,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "SimonLarsen";
     repo = "mrrescue";
-    tag = "v${version}";
-    hash = "sha256-/g4SzaI1tSJZg1wW0onQwLMMam5v8PvM45tqP2FxZCA=";
+    rev = "a5be73c60acb8d1be506f7b5e48e784492ba96ce";
+    hash = "sha256-UDfMgE7LyyXioURclA56Kx+bTrwMNDPR3evCRJ3reRM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e39009dfeb3a..84944d268c0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13729,7 +13729,7 @@ with pkgs;
   luanti-client = luanti.override { buildServer = false; };
   luanti-server = luanti.override { buildClient = false; };
 
-  mrrescue = callPackage ../games/mrrescue { love = love_0_10; };
+  mrrescue = callPackage ../games/mrrescue { };
 
   mudlet = libsForQt5.callPackage ../games/mudlet {
     lua = lua5_1;
