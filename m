From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] dhex: use https for sources
Date: Wed, 04 Mar 2026 13:14:41 +0000
Message-ID: <496560.patch.d82092655ebd@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/d82092655ebde138bf210efb4cf2a84f59515bcd
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/dh/dhex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dh/dhex/package.nix b/pkgs/by-name/dh/dhex/package.nix
index c3ae0517edb2..762eec4483b1 100644
--- a/pkgs/by-name/dh/dhex/package.nix
+++ b/pkgs/by-name/dh/dhex/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.69";
 
   src = fetchurl {
-    url = "http://www.dettus.net/dhex/dhex_${finalAttrs.version}.tar.gz";
+    url = "https://www.dettus.net/dhex/dhex_${finalAttrs.version}.tar.gz";
     sha256 = "06y4lrp29f2fh303ijk1xhspa1d4x4dm6hnyw3dd8szi3k6hnwsj";
   };
 
