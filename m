From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] enblend-enfuse: add libjpeg dependency
Date: Fri, 22 Aug 2025 22:43:46 +0000
Message-ID: <436007.patch.b222b8cf96b9@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/b222b8cf96b91eeaf6c43c2d9f0dd35eca481201
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enblend-enfuse/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/en/enblend-enfuse/package.nix b/pkgs/by-name/en/enblend-enfuse/package.nix
index 931359afb433..a7d013ea5c74 100644
--- a/pkgs/by-name/en/enblend-enfuse/package.nix
+++ b/pkgs/by-name/en/enblend-enfuse/package.nix
@@ -8,6 +8,7 @@
   glew,
   gsl,
   lcms2,
+  libjpeg,
   libpng,
   libtiff,
   libGLU,
@@ -35,6 +36,7 @@ stdenv.mkDerivation {
     glew
     gsl
     lcms2
+    libjpeg
     libpng
     libtiff
     libGLU
