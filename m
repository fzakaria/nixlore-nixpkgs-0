From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] koodo-reader: 2.0.9 -> 2.2.2
Date: Thu, 26 Mar 2026 13:38:03 +0000
Message-ID: <503745.patch.1ef8f6601704@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/1ef8f66017042596ab2502b57e6b0e302a7cc608
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/troyeguo/koodo-reader/compare/v2.0.9...v2.2.2

Changelog: https://github.com/troyeguo/koodo-reader/releases/tag/v2.2.2
(cherry picked from commit 27e9fae5e86a52024bbb183f86293be82adc2552)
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
