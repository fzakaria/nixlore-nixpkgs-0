From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] monocypher: 4.0.2 -> 4.0.3
Date: Thu, 18 Jun 2026 08:19:23 +0000
Message-ID: <532922.patch.014c0541d627@nixpkgs.nixlore.dev>
In-Reply-To: <532922@nixpkgs.nixlore.dev>
References: <532922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532922/commits/014c0541d6273da314f7a8e4569438c9e147755e
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monocypher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monocypher/package.nix b/pkgs/by-name/mo/monocypher/package.nix
index f2df4a3d8770..c5b559f60aaf 100644
--- a/pkgs/by-name/mo/monocypher/package.nix
+++ b/pkgs/by-name/mo/monocypher/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monocypher";
-  version = "4.0.2";
+  version = "4.0.3";
 
   src = fetchurl {
     url = "https://monocypher.org/download/monocypher-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ONBxeXOMDJBnfbo863p7hJa8/qdYuhpT6AP+0wrgh5w=";
+    hash = "sha256-jMm8NBpmJJAW25vXDpFC2NCu+ZRZc3RLGsBdvFXY7mY=";
   };
 
   installFlags = [ "PREFIX=$(out)" ];
