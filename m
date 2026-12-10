From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: 0.85.0 -> 0.86.0
Date: Thu, 10 Dec 2026 23:53:47 +0000
Message-ID: <600560.patch.112914192c6d@nixpkgs.nixlore.dev>
In-Reply-To: <600560@nixpkgs.nixlore.dev>
References: <600560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600560/commits/112914192c6d774c8f2980c242090da5e52b65ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index d3299b3f133e..8b9acb380bfe 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pixi";
-  version = "0.85.0";
+  version = "0.86.0";
 
   src = fetchFromGitHub {
     owner = "prefix-dev";
     repo = "pixi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bni+fOrJuLTUKPFKMaNKbI/rbSk6GujtdGJwcCaUWJA=";
+    hash = "sha256-Ssuqjg7SBE7v7On9SNqhO2S+zAFbG5w6VUSqo1GdAfU=";
   };
 
-  cargoHash = "sha256-KPgvrCy5kFTAj+qbQoHP8mPNDEbjbA6h8Yj7If1X1AQ=";
+  cargoHash = "sha256-n8c/9wTijkbPpwHHKvKJ/dbEynbQ/mt8sWujsIOcHFo=";
 
   nativeBuildInputs = [
     pkg-config
