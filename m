From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 2.6.7 -> 2.6.9
Date: Thu, 10 Dec 2026 07:45:35 +0000
Message-ID: <600211.patch.c04620b5fe16@nixpkgs.nixlore.dev>
In-Reply-To: <600211@nixpkgs.nixlore.dev>
References: <600211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600211/commits/c04620b5fe160a71f086e4d44c1c36f08462261d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index 6a8360552b1a..ddbf72971ae2 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "2.6.7";
+  version = "2.6.9";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GVrf3+tCMBNriMBtYpA8TS7dNDvQB5PLjHO/ZqHSCUY=";
+    hash = "sha256-7fJQdBC4GcBY1CeDmF9LaRx8/QNd7APRlOeCHpy9VGY=";
   };
 
-  cargoHash = "sha256-lz4afjYvvR1JAQXQn3xMw3vO5foO44zGRuW7gtwcvko=";
+  cargoHash = "sha256-iJAncoKmZY5AjighyHtbmLR0KL2yLmlJWx8cOgVhhJc=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
