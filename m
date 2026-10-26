From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia: 5.3.0 -> 5.4.0
Date: Mon, 26 Oct 2026 16:21:18 +0000
Message-ID: <579293.patch.d90e1675bed8@nixpkgs.nixlore.dev>
In-Reply-To: <579293@nixpkgs.nixlore.dev>
References: <579293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579293/commits/d90e1675bed87bd05d4f9ba0103cb3390ebe2853
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://noctalia.dev/changelogs/v5.4.0>
---
 pkgs/by-name/no/noctalia/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 27e58d860cee..d17fed9a015b 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -23,6 +23,7 @@
   harfbuzz,
   jemalloc,
   libGL,
+  libheif,
   libical,
   libjxl,
   libqalculate,
@@ -57,13 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "noctalia";
-  version = "5.3.0";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     owner = "noctalia-dev";
     repo = "noctalia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gCF1P9r0UzPah0fqBTg2nVuxuuNnRxnYYHklvq8VKZI=";
+    hash = "sha256-XuCihFGu51wBr4GaO+RgNeP7nJ1iOZC/uss5FVtqOLI=";
   };
 
   strictDeps = true;
@@ -87,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
     jemalloc
     libGL
+    libheif
     libical
     libjxl
     libqalculate
