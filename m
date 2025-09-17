From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] flint: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:18 +0000
Message-ID: <443874.patch.99d47059c26e@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/99d47059c26ee805c4e9dc0bd54d5afbc9d4e27d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/flint/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/flint/3.nix b/pkgs/development/libraries/flint/3.nix
index 3546022dc4f5..961def894bb6 100644
--- a/pkgs/development/libraries/flint/3.nix
+++ b/pkgs/development/libraries/flint/3.nix
@@ -5,7 +5,7 @@
   gmp,
   mpfr,
   ntl,
-  windows,
+  windowsPackages,
   autoconf,
   automake,
   gettext,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     ntl
   ]
   ++ lib.optionals stdenv.hostPlatform.isMinGW [
-    windows.pthreads
+    windowsPackages.pthreads
   ];
 
   # We're not using autoreconfHook because flint's bootstrap
