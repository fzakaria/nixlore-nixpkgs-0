From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-isearch: 2.20220925.4.0a-unstable-2025-11-02 -> 2.20220925.4.0a-unstable-2025-11-05
Date: Sun, 09 Nov 2025 11:14:29 +0000
Message-ID: <460026.patch.c435c50a512d@nixpkgs.nixlore.dev>
In-Reply-To: <460026@nixpkgs.nixlore.dev>
References: <460026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460026/commits/c435c50a512d91cbbdb25b0f9bbf8da88c85aa97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index f6332b86eeeb..d3d95dee078c 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "re-Isearch";
-  version = "2.20220925.4.0a-unstable-2025-11-02";
+  version = "2.20220925.4.0a-unstable-2025-11-05";
 
   src = fetchFromGitHub {
     owner = "re-Isearch";
     repo = "re-Isearch";
-    rev = "47e9a874d1343f68b67be16e8dd15661171c9270";
-    hash = "sha256-cwH4W6+7JwohP2sx5PjvZtu63GDTfmt6nWd7cSqZkBQ=";
+    rev = "4c1afb365ded2fc181d11f67a9aa4a6984990afd";
+    hash = "sha256-4sL5+V37MHnxNivl6sJBvp4NjtqOHmiftIsBCsz4tv8=";
   };
 
   patches = [
