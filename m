From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lyx: 2.5.1 -> 2.5.3
Date: Sun, 27 Sep 2026 18:53:12 +0000
Message-ID: <567595.patch.2217619e6fbe@nixpkgs.nixlore.dev>
In-Reply-To: <567595@nixpkgs.nixlore.dev>
References: <567595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567595/commits/2217619e6fbe101d713ab391fd4b87b79f5de721
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lyx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ly/lyx/package.nix b/pkgs/by-name/ly/lyx/package.nix
index a76a7b6d0966..cee7ff29b9b2 100644
--- a/pkgs/by-name/ly/lyx/package.nix
+++ b/pkgs/by-name/ly/lyx/package.nix
@@ -12,12 +12,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.5.1";
+  version = "2.5.3";
   pname = "lyx";
 
   src = fetchurl {
     url = "ftp://ftp.lyx.org/pub/lyx/stable/2.5.x/lyx-${version}.tar.xz";
-    hash = "sha256-8qI4e8s/L1RsH8E+THTLT4qmSHBs5XiO9wXdUTRNLP0=";
+    hash = "sha256-hfqrNZFZdL4XAcvMahhgajTmLMfIbgM28VKsvGFWqKY=";
   };
 
   # LaTeX is used from $PATH, as people often want to have it with extra pkgs
