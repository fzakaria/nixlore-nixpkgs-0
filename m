From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-isearch: 2.20220925.4.0a-unstable-2025-10-22 -> 2.20220925.4.0a-unstable-2025-11-02
Date: Sun, 02 Nov 2025 14:11:48 +0000
Message-ID: <457809.patch.cebf318285fe@nixpkgs.nixlore.dev>
In-Reply-To: <457809@nixpkgs.nixlore.dev>
References: <457809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457809/commits/cebf318285fe91b62ec8526abd19de809e4f3a94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index 69ea481a4a2e..f6332b86eeeb 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "re-Isearch";
-  version = "2.20220925.4.0a-unstable-2025-10-22";
+  version = "2.20220925.4.0a-unstable-2025-11-02";
 
   src = fetchFromGitHub {
     owner = "re-Isearch";
     repo = "re-Isearch";
-    rev = "749fa527c3d70aba1d82e4e1376e1fefb84ac06b";
-    hash = "sha256-AvptVlu3aU+vSYfoeHsUryHTixLnlq4HYkoisskBTdA=";
+    rev = "47e9a874d1343f68b67be16e8dd15661171c9270";
+    hash = "sha256-cwH4W6+7JwohP2sx5PjvZtu63GDTfmt6nWd7cSqZkBQ=";
   };
 
   patches = [
