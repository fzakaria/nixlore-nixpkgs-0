From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugin: 2025.0.1 -> 2026.0.0
Date: Thu, 19 Nov 2026 01:42:17 +0000
Message-ID: <590192.patch.25c86badc95f@nixpkgs.nixlore.dev>
In-Reply-To: <590192@nixpkgs.nixlore.dev>
References: <590192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590192/commits/25c86badc95f1f0393263c118a6086c1eefca863
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index 9d3bf5f3f330..ee6e3daf1f9f 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hugin";
-  version = "2025.0.1";
+  version = "2026.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/hugin/hugin-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-fPjrM6aohIzH+Bb69LyIOJIoiD1VExNtzLXLJDkSq3k=";
+    hash = "sha256-Yd6JF52XwrYBtGNroX39zyXUI+dfatUPhqy92b/03eQ=";
   };
 
   buildInputs = [
