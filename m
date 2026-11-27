From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tart: 2.37.0 -> 2.42.0
Date: Fri, 27 Nov 2026 08:30:17 +0000
Message-ID: <594016.patch.38ac8f3559fe@nixpkgs.nixlore.dev>
In-Reply-To: <594016@nixpkgs.nixlore.dev>
References: <594016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594016/commits/38ac8f3559fe6ffa8a3fa9b2d0670ad1594e56b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openai/tart/compare/2.37.0...2.42.0
(cherry picked from commit 7ab65af0898288fdcfbf7e3923fc147e746e8c54)
---
 pkgs/by-name/ta/tart/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tart/package.nix b/pkgs/by-name/ta/tart/package.nix
index fe20a3ec15cc..fb4828e30f49 100644
--- a/pkgs/by-name/ta/tart/package.nix
+++ b/pkgs/by-name/ta/tart/package.nix
@@ -14,11 +14,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.37.0";
+  version = "2.42.0";
 
   src = fetchurl {
     url = "https://github.com/openai/tart/releases/download/${finalAttrs.version}/tart.tar.gz";
-    hash = "sha256-1TF1LE2tXUIUrH/1QM78JkffH8ojONQT08AXVPVLNWs=";
+    hash = "sha256-qV3aIUtfZ2KYQw1mWoF0mS5rMA3SDGUzhbYEga6Bnd8=";
   };
   sourceRoot = ".";
 
