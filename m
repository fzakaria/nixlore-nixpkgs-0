From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgschema: 1.13.1 -> 1.13.3
Date: Mon, 19 Oct 2026 00:32:11 +0000
Message-ID: <575805.patch.e983762e5ee8@nixpkgs.nixlore.dev>
In-Reply-To: <575805@nixpkgs.nixlore.dev>
References: <575805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575805/commits/e983762e5ee8b3179270dce68404e678eea42bd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index 872ce1656046..e807e2bae7ea 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "1.13.1";
+  version = "1.13.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hSS+S16LidfSEaSJPkJiaDTdtjaJS1h3wORqpZYyT44=";
+    hash = "sha256-trc5qitebe0RNQi9VcWxdLzFsGnt+9KZbcxz7ZMxtzY=";
   };
 
   # Adapted from $src/nix/pgschema.nix
