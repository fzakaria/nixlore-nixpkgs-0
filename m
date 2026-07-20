From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmwaw: 0.3.22 -> 0.3.23
Date: Mon, 20 Jul 2026 03:32:51 +0000
Message-ID: <543691.patch.7c87263bbdcd@nixpkgs.nixlore.dev>
In-Reply-To: <543691@nixpkgs.nixlore.dev>
References: <543691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543691/commits/7c87263bbdcd8e442043048e5e349a70420c1ff1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmwaw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmwaw/package.nix b/pkgs/by-name/li/libmwaw/package.nix
index ed8cbd789a33..08a3c8fe05b4 100644
--- a/pkgs/by-name/li/libmwaw/package.nix
+++ b/pkgs/by-name/li/libmwaw/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmwaw";
-  version = "0.3.22";
+  version = "0.3.23";
 
   src = fetchurl {
     url = "mirror://sourceforge/libmwaw/libmwaw/libmwaw-${finalAttrs.version}/libmwaw-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-oaOf/Oo/8qenquDCOHfd9JGLVUv4Kw3l186Of2HqjjI=";
+    sha256 = "sha256-rDWQ9pGikE64x9yLdXuKKfEl9ZJEnkIUWa6PqSizmes=";
   };
 
   nativeBuildInputs = [ pkg-config ];
