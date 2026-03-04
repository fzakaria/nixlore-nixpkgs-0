From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] detach: use https for sources
Date: Wed, 04 Mar 2026 13:14:40 +0000
Message-ID: <496560.patch.c7a9788c2194@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/c7a9788c2194674da990a8318e5c033b26a2642a
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/de/detach/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/detach/package.nix b/pkgs/by-name/de/detach/package.nix
index a83f3721817c..0b1469c06202 100644
--- a/pkgs/by-name/de/detach/package.nix
+++ b/pkgs/by-name/de/detach/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.2.3";
 
   src = fetchzip {
-    url = "http://inglorion.net/download/detach-${finalAttrs.version}.tar.bz2";
+    url = "https://inglorion.net/download/detach-${finalAttrs.version}.tar.bz2";
     hash = "sha256-nnhJGtmPlTeqM20FAKRyhhSMViTXFpQT0A1ol4lhsoc=";
   };
 
