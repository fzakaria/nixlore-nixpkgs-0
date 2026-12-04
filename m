From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] pokemmo: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:38 +0000
Message-ID: <597288.patch.3c8bb60b56e7@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/3c8bb60b56e7bd15fde631c707a6a8bdb7537fe3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b67cef4c67e5cbd37129a938bc8004ba745d3f94)
---
 pkgs/by-name/po/pokemmo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
index 275da499e656..d141ead4f1d9 100644
--- a/pkgs/by-name/po/pokemmo/package.nix
+++ b/pkgs/by-name/po/pokemmo/package.nix
@@ -20,7 +20,7 @@
   libxrandr,
   libxscrnsaver,
   libxtst,
-  libz,
+  zlib,
   makeDesktopItem,
   makeWrapper,
   mesa,
@@ -118,7 +118,7 @@ stdenvNoCC.mkDerivation (
           makeWrapper
         ];
 
-        buildInputs = [ libz ];
+        buildInputs = [ zlib ];
 
         unpackCmd = "unzip \"$curSrc\"";
         sourceRoot = ".";
