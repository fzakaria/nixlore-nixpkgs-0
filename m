From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webdump: 0.2 -> 0.3
Date: Sat, 05 Sep 2026 00:45:14 +0000
Message-ID: <560064.patch.48235560c5b3@nixpkgs.nixlore.dev>
In-Reply-To: <560064@nixpkgs.nixlore.dev>
References: <560064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560064/commits/48235560c5b3a9de2949b76b16783f0f92c39de8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webdump/package.nix b/pkgs/by-name/we/webdump/package.nix
index 49b5aa52c996..1b7f442fdd14 100644
--- a/pkgs/by-name/we/webdump/package.nix
+++ b/pkgs/by-name/we/webdump/package.nix
@@ -5,12 +5,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "webdump";
-  version = "0.2";
+  version = "0.3";
 
   src = fetchgit {
     url = "git://git.codemadness.org/webdump";
     tag = finalAttrs.version;
-    hash = "sha256-YtgZkAnbQkIr2fhUYpSp/PaduuBFjxIkrkaROxrmT/0=";
+    hash = "sha256-XaqnFaCfTlzTkuMXrt1sQRCnO29yD1aCj/owmVAqDXU=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
