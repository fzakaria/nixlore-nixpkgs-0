From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint: 15.2.1 -> 15.5.4
Date: Thu, 23 Apr 2026 14:21:19 +0000
Message-ID: <512790.patch.f73c07f704de@nixpkgs.nixlore.dev>
In-Reply-To: <512790@nixpkgs.nixlore.dev>
References: <512790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512790/commits/f73c07f704de73e1387f45fcb378d3e0e643b818
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/textlint/textlint/compare/v15.2.1...v15.5.4

Changelog: https://github.com/textlint/textlint/blob/v15.5.4/CHANGELOG.md
---
 pkgs/by-name/te/textlint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index 279c11080103..6d6474719f7e 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -29,13 +29,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "textlint";
-  version = "15.2.1";
+  version = "15.5.4";
 
   src = fetchFromGitHub {
     owner = "textlint";
     repo = "textlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xjtmYz+O+Sn697OrBkPddv1Ma5UsOkO5v4SGlhsaYWA=";
+    hash = "sha256-5B6JfvYz0sYzjQJrbI2DotHuNyJXN2MnyadzzUibLyY=";
   };
 
   patches = [
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_9;
     fetcherVersion = 1;
-    hash = "sha256-TyKtH4HjCDTydVd/poG05Yh5nRSfcrSPzFLEE3Oq2uo=";
+    hash = "sha256-RqtSkofS8Xk+7FUGhLtfxlV/THFNy4SHmWcZbruQnno=";
   };
 
   nativeBuildInputs = [
