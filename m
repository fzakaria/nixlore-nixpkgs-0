From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solo5: 0.10.1 -> 0.13.1
Date: Sat, 06 Jun 2026 21:20:41 +0000
Message-ID: <528947.patch.a6be2141937b@nixpkgs.nixlore.dev>
In-Reply-To: <528947@nixpkgs.nixlore.dev>
References: <528947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528947/commits/a6be2141937b12ce0b06b65d1245da2d63f3c6c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solo5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
index 0f5d51a30194..b229ee6dbcdf 100644
--- a/pkgs/by-name/so/solo5/package.nix
+++ b/pkgs/by-name/so/solo5/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "0.10.1";
+  version = "0.13.1";
   # list of all theoretically available targets
   targets = [
     "genode"
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/Solo5/solo5/releases/download/v${version}/solo5-v${version}.tar.gz";
-    hash = "sha256-UfYkyE1k5S57kRLaYk7hRE4lOCuzjzcTv4SNtlqk9DU=";
+    hash = "sha256-Fbu2XnLb6yBmiMJD5eqejlVpi68yvMRggYrhXtDdQ0Y=";
   };
 
   configurePhase = ''
