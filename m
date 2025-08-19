From: "Yovko Lambrev" <yovko@yovko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_24: 1.24.5 -> 1.24.6
Date: Tue, 19 Aug 2025 06:23:50 +0000
Message-ID: <434911.patch.5c7fc0c3e234@nixpkgs.nixlore.dev>
In-Reply-To: <434911@nixpkgs.nixlore.dev>
References: <434911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434911/commits/5c7fc0c3e2344812e29ca544ec998d0eeb388d09
X-GitHub-Login: yovko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
index a3fc7aea6e48..aed38dafb9d1 100644
--- a/pkgs/development/compilers/go/1.24.nix
+++ b/pkgs/development/compilers/go/1.24.nix
@@ -27,11 +27,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.24.5";
+  version = "1.24.6";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-dP2wnyNS4rJbeUPlaDbJtHNj0o3sHItWxKlXDzC49Z8=";
+    hash = "sha256-4ctVgqq1iGaLwEwH3hhogHD2uMmyqvNh+CHhm9R8/b0=";
   };
 
   strictDeps = true;
