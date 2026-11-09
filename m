From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libddwaf: 2.1.0 -> 2.2.0
Date: Mon, 09 Nov 2026 14:12:44 +0000
Message-ID: <585489.patch.159d7a91c278@nixpkgs.nixlore.dev>
In-Reply-To: <585489@nixpkgs.nixlore.dev>
References: <585489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585489/commits/159d7a91c27812d73c00690c633555c68b3576ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libddwaf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libddwaf/package.nix b/pkgs/by-name/li/libddwaf/package.nix
index 7b09faa17b53..102563a248b6 100644
--- a/pkgs/by-name/li/libddwaf/package.nix
+++ b/pkgs/by-name/li/libddwaf/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libddwaf";
-  version = "2.1.0";
+  version = "2.2.0";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "DataDog";
     repo = "libddwaf";
     tag = finalAttrs.version;
-    hash = "sha256-QS6nyd4cyKhZ3cL+5WOgqtBBYecxHqrUAZPBO00fy7M=";
+    hash = "sha256-8zFNjHHQvb2C9OKbhhoxX+DizpjzpR14aBnRHrcO1Xs=";
   };
 
   nativeBuildInputs = [ cmake ];
