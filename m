From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] s7: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:16 +0000
Message-ID: <443874.patch.f0bc9b785dba@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/f0bc9b785dba804c882799510d331db28699ca88
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 100df45b8da3..558fb5d317a8 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -8,7 +8,7 @@
   libmpc,
   mpfr,
   notcurses,
-  windows,
+  windowsPackages,
 
   gsl,
   man,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       libmpc
     ]
     ++ lib.optional withNrepl notcurses
-    ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
+    ++ lib.optional stdenv.hostPlatform.isMinGW windowsPackages.pthreads;
 
   # The following scripts are modified from [Guix's](https://packages.guix.gnu.org/packages/s7/).
 
