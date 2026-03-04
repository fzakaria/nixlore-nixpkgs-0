From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] flpsed: use https for sources
Date: Wed, 04 Mar 2026 13:15:05 +0000
Message-ID: <496560.patch.98eabca72fd6@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/98eabca72fd6e50d6f0701d3c37d1e3e311d63a6
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/fl/flpsed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flpsed/package.nix b/pkgs/by-name/fl/flpsed/package.nix
index 5984ceefb580..6dc2cd562c36 100644
--- a/pkgs/by-name/fl/flpsed/package.nix
+++ b/pkgs/by-name/fl/flpsed/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.7.3";
 
   src = fetchurl {
-    url = "http://www.flpsed.org/flpsed-${finalAttrs.version}.tar.gz";
+    url = "https://www.flpsed.org/flpsed-${finalAttrs.version}.tar.gz";
     sha256 = "0vngqxanykicabhfdznisv82k5ypkxwg0s93ms9ribvhpm8vf2xp";
   };
 
