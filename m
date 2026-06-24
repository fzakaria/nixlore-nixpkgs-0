From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: 3.19.2 -> 3.20.1
Date: Wed, 24 Jun 2026 14:55:28 +0000
Message-ID: <534972.patch.f6c043477022@nixpkgs.nixlore.dev>
In-Reply-To: <534972@nixpkgs.nixlore.dev>
References: <534972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534972/commits/f6c0434770226b5dc58092068c483e9751e0d0c8
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mealie-recipes/mealie/releases/tag/v3.20.1
---
 pkgs/by-name/me/mealie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index ffcf70e2763f..73876dc5f337 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -19,12 +19,12 @@
 }:
 
 let
-  version = "3.19.2";
+  version = "3.20.1";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-OH48XiOoaIdVCl5tm22OaI5UKKlhj8b0uVsGlgsjx6I=";
+    hash = "sha256-SkPbu0DUNyjo1ARjZX+BXq+3ehZqnrku9kPjwsTJfuM=";
   };
 
   frontend = stdenv.mkDerivation {
@@ -36,7 +36,7 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/frontend/yarn.lock";
-      hash = "sha256-q3dqJrzqEx0G3Q/EGhjVzBd6XTAn6cELfaqLJCD5kFs=";
+      hash = "sha256-nhV93uRfKUa/G7ikJkd6l9IudgMk7PZ7ujZNnwIZ71k=";
     };
 
     nativeBuildInputs = [
