From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyauth: 1.2.0 -> 1.2.7
Date: Mon, 14 Sep 2026 07:12:20 +0000
Message-ID: <563116.patch.9edd86967ce8@nixpkgs.nixlore.dev>
In-Reply-To: <563116@nixpkgs.nixlore.dev>
References: <563116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563116/commits/9edd86967ce80f16504df252603d36a4029b146e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyauth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
index 432f3f6afb2a..cfac3f1931f7 100644
--- a/pkgs/by-name/pr/proxyauth/package.nix
+++ b/pkgs/by-name/pr/proxyauth/package.nix
@@ -14,17 +14,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxyauth";
-  version = "1.2.0";
+  version = "1.2.7";
 
   src = fetchFromForgejo {
     domain = "git.proxyauth.app";
     owner = "ProxyAuth";
     repo = "ProxyAuth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Im6BfBhzxrcbaZ0rvy0+dQ4Dx8L2NQz7zMc1SOY6xnY=";
+    hash = "sha256-48W6p7ApIXYbfyaVfTuXksqLjES8Rr5VcteoJpMf6hg=";
   };
 
-  cargoHash = "sha256-q7goMwGtcBnnYXqhylmygQFTEGzTQG6IbgUhuKRiw+8=";
+  cargoHash = "sha256-E5aRkUF+zE1+YjKdZVqsVhZSfMjmWzxcRflKyV9c7bo=";
 
   nativeBuildInputs = [
     pkg-config
