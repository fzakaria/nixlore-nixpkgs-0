From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astyle: 3.6.26 -> 3.6.28
Date: Mon, 30 Nov 2026 06:53:02 +0000
Message-ID: <595418.patch.bad9b8114ff5@nixpkgs.nixlore.dev>
In-Reply-To: <595418@nixpkgs.nixlore.dev>
References: <595418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595418/commits/bad9b8114ff54332940b12a59e1d2eba0dbc81e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astyle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astyle/package.nix b/pkgs/by-name/as/astyle/package.nix
index 1fd8d6656c25..bdfda5e8b84c 100644
--- a/pkgs/by-name/as/astyle/package.nix
+++ b/pkgs/by-name/as/astyle/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "astyle";
-  version = "3.6.26";
+  version = "3.6.28";
 
   src = fetchurl {
     url = "mirror://sourceforge/astyle/astyle-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-PwVDKXwkpdU7W3RH5+9nSAS0HGcXG4t+uz48TSA+MLc=";
+    hash = "sha256-gWu9HjxBsNxgauEP3VSSJTAw/FUGkD1h81db/5F4t9Q=";
   };
 
   nativeBuildInputs = [ cmake ];
