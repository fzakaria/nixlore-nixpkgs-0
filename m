From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] koodo-reader: 2.2.2 -> 2.2.3
Date: Mon, 17 Nov 2025 07:40:24 +0000
Message-ID: <462504.patch.6b18bd268103@nixpkgs.nixlore.dev>
In-Reply-To: <462504@nixpkgs.nixlore.dev>
References: <462504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462504/commits/6b18bd268103f97ee1a74cc783121875f4699624
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/troyeguo/koodo-reader/releases/tag/v2.2.3
---
 pkgs/by-name/ko/koodo-reader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
index ecc4bad614df..8ce9ba71e4b9 100644
--- a/pkgs/by-name/ko/koodo-reader/package.nix
+++ b/pkgs/by-name/ko/koodo-reader/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "koodo-reader";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "troyeguo";
     repo = "koodo-reader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qfDqatv2OieVcgSzEW+ISbAwNyDTsWTynaxIR3lz1Uo=";
+    hash = "sha256-VQC1xvFw6TDw6P3UcQ4Y++UpjSgEGiRh0M+i1Z8O+N4=";
   };
 
   patches = [
