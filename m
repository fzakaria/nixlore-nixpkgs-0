From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdsoap: 2.2.0 -> 2.3.0
Date: Fri, 13 Mar 2026 20:31:31 +0000
Message-ID: <499666.patch.ea6bc44dc1bd@nixpkgs.nixlore.dev>
In-Reply-To: <499666@nixpkgs.nixlore.dev>
References: <499666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499666/commits/ea6bc44dc1bdffeb8480ac938a44721a3e7b20ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kdsoap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kdsoap/default.nix b/pkgs/development/libraries/kdsoap/default.nix
index fd1d957fe076..0fa2ece9edfc 100644
--- a/pkgs/development/libraries/kdsoap/default.nix
+++ b/pkgs/development/libraries/kdsoap/default.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "kdsoap";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/KDAB/KDSoap/releases/download/kdsoap-${version}/kdsoap-${version}.tar.gz";
-    sha256 = "sha256-2e8RlIRCGXyfpEvW+63IQrcoCmDfxAV3r2b97WN681Y=";
+    sha256 = "sha256-0hhJURRct2jMMDdqEHAb4ThpoWTBJy0J+DG6LRlfAt4=";
   };
 
   outputs = [
