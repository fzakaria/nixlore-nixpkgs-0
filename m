From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 2026.10.15-8431.b4a7c36 -> 2026.10.22-8467.7aaf947
Date: Thu, 22 Oct 2026 23:05:10 +0000
Message-ID: <577559.patch.c435c59ad692@nixpkgs.nixlore.dev>
In-Reply-To: <577559@nixpkgs.nixlore.dev>
References: <577559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577559/commits/c435c59ad692c90993a4d4fcfe5f210ab87a9cbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index bf69b1c561ea..6763a7ab37ea 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "2026.10.15-8431.b4a7c36";
+  version = "2026.10.22-8467.7aaf947";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7+OFv2KZKKtnTVkGRc3Oq7F6Lt9iLg4cM2QcTIn4onk=";
+    hash = "sha256-N7eYVu2CMFLrM862QsRU3DxczG+sFgCdAYi55uLLt4k=";
   };
 
   patches = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 3;
-    hash = "sha256-n5ejyhMyJ9814d+bPel4RDZvpbNO8NE2qh3qKEIJCmY=";
+    hash = "sha256-D0m3kGgnSrL0KZ8dBNM2Ab7Kh8GqrIam1W/ImAUaMi4=";
     pnpm = pnpm_10;
   };
 
