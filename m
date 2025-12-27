From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xreader: Add fixme for mathjax-directory
Date: Sat, 27 Dec 2025 15:40:06 +0000
Message-ID: <474584.patch.8ec58fd618ea@nixpkgs.nixlore.dev>
In-Reply-To: <474584@nixpkgs.nixlore.dev>
References: <474584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474584/commits/8ec58fd618ea4e6728fe1294d8d7eda21ac99633
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.archlinux.org/archlinux/packaging/packages/xreader/-/blob/4.6.0-1/PKGBUILD?ref_type=tags#L28
---
 pkgs/by-name/xr/xreader/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index 78d0c4d09588..6cbe4aa32ac7 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
+    # FIXME: `MathJax.js` is only available in MathJax 2.7.x.
     "-Dmathjax-directory=${mathjax}"
     "-Dintrospection=true"
   ]
