From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/42] pokemmo: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:49 +0000
Message-ID: <597089.patch.b67cef4c67e5@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/b67cef4c67e5cbd37129a938bc8004ba745d3f94
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
