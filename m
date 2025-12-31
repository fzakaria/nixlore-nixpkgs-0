From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-isearch: 2.20220925.4.0a-unstable-2025-12-10 -> 2.20220925.4.0a-unstable-2025-12-30
Date: Wed, 31 Dec 2025 16:39:23 +0000
Message-ID: <475663.patch.4cd3c383938b@nixpkgs.nixlore.dev>
In-Reply-To: <475663@nixpkgs.nixlore.dev>
References: <475663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475663/commits/4cd3c383938be42096a67da7d2e97e7736cf2c85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index a77146ec8962..feef672373c9 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "re-Isearch";
-  version = "2.20220925.4.0a-unstable-2025-12-10";
+  version = "2.20220925.4.0a-unstable-2025-12-30";
 
   src = fetchFromGitHub {
     owner = "re-Isearch";
     repo = "re-Isearch";
-    rev = "dfd0c39f62d83708b72ebc9332e7029c1d9be5b6";
-    hash = "sha256-BGlpXOL5TBui+5OTaxLAsiRCIcp9Rg8J2IFtXn6EeoU=";
+    rev = "cff7cd6d0fdcc42e87f6e1ffb24a51f2880c061f";
+    hash = "sha256-VxWhEhxTfWU4Gfsq8PY3SCxb7Gvckh0pr7GsNSdCl2w=";
   };
 
   patches = [
