From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoneminder: run through `treefmt`
Date: Wed, 14 Oct 2026 20:53:46 +0000
Message-ID: <574141.patch.14bea36dee0f@nixpkgs.nixlore.dev>
In-Reply-To: <574141@nixpkgs.nixlore.dev>
References: <574141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574141/commits/14bea36dee0f8ef63bd7fa9a50843bf09310c4be
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently backported PR is now under the same formatting scrutiny as
the PR against master. So run ZoneMinder's package through `treefmt` to
make PR linter happy.

The resultant Nix derivation is not changed.

Not-cherry-picked-because: unstable has advanced to 1.38.x series
---
 pkgs/by-name/zo/zoneminder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index 363e61b3a3cf..532ee1d83605 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -81,7 +81,7 @@ let
   perlBin = "${perl}/bin/perl";
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zoneminder";
   version = "1.36.39+git20261015_41b48ee";
 
