From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guile-gnutls: 5.0.2 -> 5.0.3
Date: Thu, 22 Oct 2026 13:35:16 +0000
Message-ID: <577374.patch.400de9919ddf@nixpkgs.nixlore.dev>
In-Reply-To: <577374@nixpkgs.nixlore.dev>
References: <577374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577374/commits/400de9919ddf6a75a5c34fb1c142026f22d0c15b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-gnutls/package.nix b/pkgs/by-name/gu/guile-gnutls/package.nix
index 2ffd949aa77f..b629234ae281 100644
--- a/pkgs/by-name/gu/guile-gnutls/package.nix
+++ b/pkgs/by-name/gu/guile-gnutls/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-gnutls";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchurl {
     url = "mirror://gnu/gnutls/guile-gnutls-${finalAttrs.version}.tar.gz";
-    hash = "sha256-droqD0ft3n/S9YP8EWLtHOgzm9r36dnMOTh/zJX7k1s=";
+    hash = "sha256-Iwrk+J3/rG1X//YYQQYRgg4VUJB67vYGWxIf5kEKe2s=";
   };
 
   strictDeps = true;
