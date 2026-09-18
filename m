From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caelestia-shell: 2.4.0 -> 2.5.0
Date: Fri, 18 Sep 2026 19:32:03 +0000
Message-ID: <564695.patch.be70a981dbef@nixpkgs.nixlore.dev>
In-Reply-To: <564695@nixpkgs.nixlore.dev>
References: <564695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564695/commits/be70a981dbefe68982e881973e9ff8a8437e82b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caelestia-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caelestia-shell/package.nix b/pkgs/by-name/ca/caelestia-shell/package.nix
index e43949741ecc..fdfe56bb6fdc 100644
--- a/pkgs/by-name/ca/caelestia-shell/package.nix
+++ b/pkgs/by-name/ca/caelestia-shell/package.nix
@@ -33,8 +33,8 @@
   withCli ? true,
 }:
 let
-  version = "2.4.0";
-  rev = "24aa15eefdb146350d2548c0a015b04eddbd1008";
+  version = "2.5.0";
+  rev = "d999d4878ee4cec134168e60d913714566a8cfa6";
 
   m3shapes_src = fetchFromGitHub {
     owner = "soramanew";
@@ -75,7 +75,7 @@ let
 
   shellSrc = fetchurl {
     url = "https://github.com/caelestia-dots/shell/releases/download/v${version}/caelestia-shell-v${version}.tar.gz";
-    hash = "sha256-r3SRcn/zBplpgVD598GGCJzNFxpQne8zK8uh3hyzF3E=";
+    hash = "sha256-a++f7/n5xq/rb98Lm7HPw8/X3/TCoCDoB51nIJdfO2o=";
   };
 
   extras = stdenv.mkDerivation {
