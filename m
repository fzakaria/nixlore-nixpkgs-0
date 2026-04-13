From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: 407 -> 409
Date: Mon, 13 Apr 2026 21:50:38 +0000
Message-ID: <509746.patch.98942d4ba09b@nixpkgs.nixlore.dev>
In-Reply-To: <509746@nixpkgs.nixlore.dev>
References: <509746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509746/commits/98942d4ba09b27c8d1b4ac78c0222518e121f0b5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://invisible-island.net/xterm/xterm.log.html#xterm_408
- https://invisible-island.net/xterm/xterm.log.html#xterm_409
---
 pkgs/by-name/xt/xterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index a43c046ee57f..daa2b60ed1b5 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xterm";
-  version = "407";
+  version = "409";
 
   src = fetchurl {
     urls = [
       "https://invisible-island.net/archives/xterm/${finalAttrs.pname}-${finalAttrs.version}.tgz"
       "https://invisible-mirror.net/archives/xterm/${finalAttrs.pname}-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-ITbrpTAGiht1Zau/F4IydPXO+3/jYYNVy8idxVyLe2o=";
+    hash = "sha256-NJ3HVcSSmcpLjjqQ9yAd/0GHeh5qwWEp5DnXZJMkbEA=";
   };
 
   patches = [ ./sixel-256.support.patch ];
