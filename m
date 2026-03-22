From: "Danylo Kondratiev" <danylo@posteo.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] guile-irregex: 0.9.11 -> 0.9.12
Date: Sun, 22 Mar 2026 10:45:13 +0000
Message-ID: <502169.patch.e6ea3f54f7f0@nixpkgs.nixlore.dev>
In-Reply-To: <502169@nixpkgs.nixlore.dev>
References: <502169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502169/commits/e6ea3f54f7f012920172015d8b8063ba55415c0e
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-irregex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-irregex/package.nix b/pkgs/by-name/gu/guile-irregex/package.nix
index f1c37470c3cd..47b162c94cbf 100644
--- a/pkgs/by-name/gu/guile-irregex/package.nix
+++ b/pkgs/by-name/gu/guile-irregex/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-irregex";
-  version = "0.9.11";
+  version = "0.9.12";
 
   src = fetchzip {
     url = "https://synthcode.com/scheme/irregex/irregex-${finalAttrs.version}.tar.gz";
-    hash = "sha256-abBCMNsr6GTBOm+eQWuOX8JYx/qMA/V6TwGdYRjznWU=";
+    hash = "sha256-Iwt6mdgp5d0q2hweU2+9dPLs8j4Jd4GOdZvfvTe8Uvw=";
   };
 
   strictDeps = true;
