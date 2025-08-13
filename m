From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-websocket: 0.2.0 -> 0.2.1
Date: Wed, 13 Aug 2025 12:55:02 +0000
Message-ID: <433385.patch.8e9c105b1b90@nixpkgs.nixlore.dev>
In-Reply-To: <433385@nixpkgs.nixlore.dev>
References: <433385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433385/commits/8e9c105b1b90b23625e6c81d93d28b398802ae69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-websocket/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
index 9c2a8ec5a38e..14a04a1845f6 100644
--- a/pkgs/by-name/gu/guile-websocket/package.nix
+++ b/pkgs/by-name/gu/guile-websocket/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-websocket";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchurl {
     url = "https://files.dthompson.us/releases/guile-websocket/guile-websocket-${finalAttrs.version}.tar.gz";
-    hash = "sha256-7jxj+I5WpqtGu99zrzl92eIZUThy69A4CsLzXnp4dpA=";
+    hash = "sha256-MurFAPXYjp1oq9gNCIH2e8xLmVsMUH0OdCpTVxhffVU=";
   };
 
   strictDeps = true;
