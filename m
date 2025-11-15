From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] folly: remove obsolete darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:23 +0000
Message-ID: <462019.patch.ef0e481a197a@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/ef0e481a197ac6a3ed516d0e7e9ffb8bd0c73f14
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 2e6584d32482..ed6f28899a77 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -21,7 +21,6 @@
   zstd,
   libiberty,
   libunwind,
-  darwinMinVersionHook,
 
   boost,
   fmt,
@@ -77,9 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
     libiberty
     libunwind
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "13.3")
   ];
 
   propagatedBuildInputs = [
