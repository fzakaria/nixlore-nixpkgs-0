From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] koodo-reader: 2.0.9 -> 2.2.2
Date: Mon, 17 Nov 2025 07:40:22 +0000
Message-ID: <462504.patch.27e9fae5e86a@nixpkgs.nixlore.dev>
In-Reply-To: <462504@nixpkgs.nixlore.dev>
References: <462504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462504/commits/27e9fae5e86a52024bbb183f86293be82adc2552
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/troyeguo/koodo-reader/compare/v2.0.9...v2.2.2

Changelog: https://github.com/troyeguo/koodo-reader/releases/tag/v2.2.2
---
 pkgs/by-name/ko/koodo-reader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
index 34f6ebf93089..34644fbbf6b9 100644
--- a/pkgs/by-name/ko/koodo-reader/package.nix
+++ b/pkgs/by-name/ko/koodo-reader/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "koodo-reader";
-  version = "2.0.9";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "troyeguo";
     repo = "koodo-reader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t93yRd9TrtGZogjpSy0Bse0cM5BFyMaSxFYQFZZyvPM=";
+    hash = "sha256-qfDqatv2OieVcgSzEW+ISbAwNyDTsWTynaxIR3lz1Uo=";
   };
 
   patches = [
