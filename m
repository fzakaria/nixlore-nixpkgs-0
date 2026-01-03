From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js: 2.5.308 -> 2.5.311
Date: Sat, 03 Jan 2026 09:40:31 +0000
Message-ID: <476542.patch.72883634c453@nixpkgs.nixlore.dev>
In-Reply-To: <476542@nixpkgs.nixlore.dev>
References: <476542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476542/commits/72883634c4539fd6590d0e143747783eed49ed2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index ba04ef934f7d..1b8541c66be9 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "wiki-js";
-  version = "2.5.308";
+  version = "2.5.311";
 
   src = fetchurl {
     url = "https://github.com/Requarks/wiki/releases/download/v${version}/wiki-js.tar.gz";
-    sha256 = "sha256-DvMkzGET5UcnmWcBmhiFk4MictkE3LYa621QWxBu190=";
+    hash = "sha256-XNWJ2XyjTJmt+/Yjiu+w2nIZS9fqlyi11aiV5V4ekwI=";
   };
 
   # Unpack the tarball into a subdir. All the contents are copied into `$out`.
