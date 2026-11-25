From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdcat: 2.20.0 -> 2.20.2
Date: Wed, 25 Nov 2026 12:15:21 +0000
Message-ID: <593025.patch.dc93ae930302@nixpkgs.nixlore.dev>
In-Reply-To: <593025@nixpkgs.nixlore.dev>
References: <593025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593025/commits/dc93ae930302c2ef5f49d3e0b8f8b8c83d611c66
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10872234340c78e112f283f353a9c2b0fe84c8cc)
---
 pkgs/by-name/md/mdcat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdcat/package.nix b/pkgs/by-name/md/mdcat/package.nix
index 4fad692a0657..4771f048c941 100644
--- a/pkgs/by-name/md/mdcat/package.nix
+++ b/pkgs/by-name/md/mdcat/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdcat";
-  version = "2.20.0";
+  version = "2.20.2";
 
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     owner = "BIRSAx2";
     repo = "mdcat";
     tag = "mdcat-${version}";
-    hash = "sha256-w/kW6Kf7kb6XENXCxJeXgMNDpB0V9zZms2pnL7ksvHQ=";
+    hash = "sha256-AVwPQeC2RYzLEf26xlr1RoNN72/JGIx/9zFaozd8+qs=";
   };
 
   nativeBuildInputs = [
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  cargoHash = "sha256-et8vejUrS4ei6OZG30fBGY9pVS7kdrJpNXHbdWqEioE=";
+  cargoHash = "sha256-03V+KoN0kCsB3PyvsSxZwNWT8r+7ncFiNnhJ0H/R2tE=";
 
   nativeCheckInputs = [
     # mdpick test pipes through `less -r`
