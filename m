From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktlint: 1.7.1 -> 1.8.0
Date: Thu, 13 Nov 2025 19:55:18 +0000
Message-ID: <461349.patch.c6fc08652d9e@nixpkgs.nixlore.dev>
In-Reply-To: <461349@nixpkgs.nixlore.dev>
References: <461349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461349/commits/c6fc08652d9ea0aea3d7de559c72a4edd07354b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kt/ktlint/package.nix b/pkgs/by-name/kt/ktlint/package.nix
index bf619c57684c..9c4e51fae848 100644
--- a/pkgs/by-name/kt/ktlint/package.nix
+++ b/pkgs/by-name/kt/ktlint/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ktlint";
-  version = "1.7.1";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "https://github.com/pinterest/ktlint/releases/download/${version}/ktlint";
-    sha256 = "sha256-tZagXwk2ThmXtkQVJoOvEv71iUTzrPq994Bx9aSQ65g=";
+    sha256 = "sha256-o/1iAgfVxA2myniblef4I8VOhUt/ref2E+kQlqNwbXU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
