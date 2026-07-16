From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scroll-reverser: Use direct link
Date: Thu, 16 Jul 2026 16:17:27 +0000
Message-ID: <542636.patch.4e31f1cf1404@nixpkgs.nixlore.dev>
In-Reply-To: <542636@nixpkgs.nixlore.dev>
References: <542636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542636/commits/4e31f1cf140476ac73e316d091ecc442582923d0
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid the WBM indirection, since the link is live.
---
 pkgs/by-name/sc/scroll-reverser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix
index df6875e0f672..8e494fb4a888 100644
--- a/pkgs/by-name/sc/scroll-reverser/package.nix
+++ b/pkgs/by-name/sc/scroll-reverser/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "1.9";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20250427052440/https://pilotmoon.com/downloads/ScrollReverser-${finalAttrs.version}.zip";
+    url = "https://pilotmoon.com/downloads/ScrollReverser-${finalAttrs.version}.zip";
     hash = "sha256-CWHbtvjvTl7dQyvw3W583UIZ2LrIs7qj9XavmkK79YU=";
   };
 
