From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsnes2: 2.2.2 -> 2.2.3
Date: Wed, 26 Aug 2026 15:07:38 +0000
Message-ID: <556754.patch.052b3c2cd791@nixpkgs.nixlore.dev>
In-Reply-To: <556754@nixpkgs.nixlore.dev>
References: <556754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556754/commits/052b3c2cd79154e33e7975fe52350a9330258237
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsnes2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
index fd0af619af0f..5b57b2d0d0a1 100644
--- a/pkgs/by-name/zs/zsnes2/package.nix
+++ b/pkgs/by-name/zs/zsnes2/package.nix
@@ -6,13 +6,13 @@
 
 pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "zsnes2";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "zsnes";
     tag = finalAttrs.version;
-    hash = "sha256-GmfCqMwdGVlWlmWKYjpgdnH79nh6R0wsIujRTpABj44=";
+    hash = "sha256-tZFRxk1a2dbvF2IurQ4kxo+oLI8sCdnLhAKILFo93FY=";
   };
 
   nativeBuildInputs = [
