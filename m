From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] foomatic-db: 0-unstable-2026-08-13 -> 0-unstable-2026-09-04
Date: Fri, 14 Aug 2026 13:41:06 +0000
Message-ID: <552653.patch.8ce9c94cf004@nixpkgs.nixlore.dev>
In-Reply-To: <552653@nixpkgs.nixlore.dev>
References: <552653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552653/commits/8ce9c94cf004c91be0b2b73e3312de276d4f0edc
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change
https://github.com/OpenPrinting/foomatic-db/commit/b197a2bfbfb1a383cc557ede9d60f9f72a2f68e7
updates the driver url of the `cjet` driver,
which in turn affects the `driverUrl` in
`Canon-LBP-4U-cjet.ppd` and `Canon-LBP-8A1-cjet.ppd`
in the `foomatic-db-ppd*` packages.
---
 pkgs/by-name/fo/foomatic-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 463c9f3bb1ca..2f7c349bab98 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -15,15 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "0-unstable-2026-08-13";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db";
-    rev = "a8bdf5fbe1f736afabd188cbcacb95f459492e3f";
-    hash = "sha256-ySDZNL9/qureR12T9kxh1IJtv7Xret47HO1CZiFQ8mM=";
+    rev = "76dd1e31354c189b2edd9ae8201285d622c89395";
+    hash = "sha256-rTowiKV4alVAw9qrqSARVL2Fl+soIzhwQYlANiRXI74=";
   };
 
   strictDeps = true;
