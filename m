From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hivex: 1.3.24 -> 1.3.26
Date: Wed, 11 Nov 2026 01:43:43 +0000
Message-ID: <586516.patch.213e2a636251@nixpkgs.nixlore.dev>
In-Reply-To: <586516@nixpkgs.nixlore.dev>
References: <586516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586516/commits/213e2a636251981bd43f8394f026bd3db15889da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hivex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hivex/package.nix b/pkgs/by-name/hi/hivex/package.nix
index 5cef21df44c6..19ca52d29ef9 100644
--- a/pkgs/by-name/hi/hivex/package.nix
+++ b/pkgs/by-name/hi/hivex/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "hivex";
-  version = "1.3.24";
+  version = "1.3.26";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/hivex/hivex-${version}.tar.gz";
-    hash = "sha256-pS+kXOzJp4rbLShgXWgmHk8f1FFKd4pUcwE9LMyKGTw=";
+    hash = "sha256-6d3G2sYxRritmqGa2AvVovcrKj8flavK//5tl8YgkV8=";
   };
 
   patches = [ ./hivex-syms.patch ];
