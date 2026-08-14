From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] foomatic-db: 0-unstable-2026-02-09 -> 0-unstable-2026-08-13
Date: Fri, 14 Aug 2026 13:41:05 +0000
Message-ID: <552653.patch.c47cb6dd5654@nixpkgs.nixlore.dev>
In-Reply-To: <552653@nixpkgs.nixlore.dev>
References: <552653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552653/commits/c47cb6dd5654ab4b72218e08742c02d52d758327
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change
https://github.com/OpenPrinting/foomatic-db/commit/a8bdf5fbe1f736afabd188cbcacb95f459492e3f
removes the "omni" driver as obsolete
(not affecting any ppd files generated
here or in `foomatic-db-ppds`).
---
 pkgs/by-name/fo/foomatic-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 28fdcdbbe58c..463c9f3bb1ca 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -15,15 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "0-unstable-2026-02-09";
+  version = "0-unstable-2026-08-13";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db";
-    rev = "57e546cb7774c7b03e7090ced65fb1ffd552f33d";
-    hash = "sha256-mQEOV+NJId5h/hYOL+2JrEHjqM77qRExDNeqZ0IyA08=";
+    rev = "a8bdf5fbe1f736afabd188cbcacb95f459492e3f";
+    hash = "sha256-ySDZNL9/qureR12T9kxh1IJtv7Xret47HO1CZiFQ8mM=";
   };
 
   strictDeps = true;
