From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ams: move to SRI-hash
Date: Tue, 14 Jul 2026 17:02:44 +0000
Message-ID: <541876.patch.df1ec056f55d@nixpkgs.nixlore.dev>
In-Reply-To: <541876@nixpkgs.nixlore.dev>
References: <541876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541876/commits/df1ec056f55d025247801bc0a8185b6afb39ef7b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Harinn <prinn.dev@pm.me>
---
 pkgs/by-name/am/ams/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/ams/package.nix b/pkgs/by-name/am/ams/package.nix
index 7439111a50f8..a75d0e1e7cd3 100644
--- a/pkgs/by-name/am/ams/package.nix
+++ b/pkgs/by-name/am/ams/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchgit {
     url = "https://git.code.sf.net/p/alsamodular/ams.git";
-    sha256 = "0qdyz5llpa94f3qx1xi1mz97vl5jyrj1mqff28p5g9i5rxbbk8z9";
+    hash = "sha256-6aO5Vs8lplcuEs7hGmT2stB90q8h9tDxcCSpS2n5vmE=";
     tag = "Release-${finalAttrs.version}";
   };
 
