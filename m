From: "androvonx95" <androvonx95@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] common-licenses: 13 -> 13.8+deb13u6
Date: Sun, 26 Jul 2026 10:03:57 +0000
Message-ID: <545898.patch.ec1114106388@nixpkgs.nixlore.dev>
In-Reply-To: <545898@nixpkgs.nixlore.dev>
References: <545898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545898/commits/ec1114106388b8b44404d5f07c61a43ebcebe3d4
X-GitHub-Login: androvonx95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian's pool only keeps the current version of base-files, so the
pinned 13 tarball now returns 404 and the package fails to build.

https://tracker.debian.org/pkg/base-files

Assisted-by: Claude Opus 4.8
---
 pkgs/by-name/co/common-licenses/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/common-licenses/package.nix b/pkgs/by-name/co/common-licenses/package.nix
index 53b819bcf086..e5bc3d97abf6 100644
--- a/pkgs/by-name/co/common-licenses/package.nix
+++ b/pkgs/by-name/co/common-licenses/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "common-licenses";
-  version = "13";
+  version = "13.8+deb13u6";
 
   src = fetchurl {
     url = "http://deb.debian.org/debian/pool/main/b/base-files/base-files_${finalAttrs.version}.tar.xz";
-    hash = "sha256-Q5FTvfKWSBE1ywuAH+RnZdyD+LmRSgJ11qFiM53hL1Y=";
+    hash = "sha256-DYwBjVYiE6onSoIQBCu8PEyphaQ6deACHeS/pNlyLjQ=";
   };
 
   installPhase = ''
