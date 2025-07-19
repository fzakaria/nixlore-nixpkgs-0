From: "silmaril42" <31900904+silmaril42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] update hash for JAlbum 37.7.3
Date: Sat, 19 Jul 2025 18:15:56 +0000
Message-ID: <426724.patch.e7340c96936f@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724/commits/e7340c96936fe47ae15d6ffc8cb303984602994c
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a problem: Under the same download URL for version 37.7 new versions with a change in the third digit are provided. I can see no way to determine this version number while downloading.

Co-authored-by: thtrf <82712122+thtrf@users.noreply.github.com>
---
 pkgs/by-name/ja/jalbum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jalbum/package.nix b/pkgs/by-name/ja/jalbum/package.nix
index 47bb77794a71..ff8df972774c 100644
--- a/pkgs/by-name/ja/jalbum/package.nix
+++ b/pkgs/by-name/ja/jalbum/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://download.jalbum.net/download/${version}/jAlbum.zip";
-    sha256 = "QGy8agZ88Q0npcodnP6S/BF4lQEGbUMlQa8v7T2kNWU=";
+    hash = "sha256-kQTBd7WkR6cgUl4Gke9ZcHBtizNS4uYCFaqexpRjLZE=";
   };
 
   nativeBuildInputs = [
