From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-language-server: 6.0.3 -> 6.1.0
Date: Sat, 14 Nov 2026 17:36:36 +0000
Message-ID: <588285.patch.09030e24a23b@nixpkgs.nixlore.dev>
In-Reply-To: <588285@nixpkgs.nixlore.dev>
References: <588285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588285/commits/09030e24a23b3af3882329f55688e1ea156d89af
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/typescript-language-server/typescript-language-server/compare/v6.0.3...v6.1.0

Changelog: https://github.com/typescript-language-server/typescript-language-server/releases/tag/v6.1.0
---
 pkgs/by-name/ty/typescript-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
index 92d62946f2f9..fb343c0a9470 100644
--- a/pkgs/by-name/ty/typescript-language-server/package.nix
+++ b/pkgs/by-name/ty/typescript-language-server/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typescript-language-server";
-  version = "6.0.3";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "typescript-language-server";
     repo = "typescript-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FOsOphQWtSKnUY87zEtAA5mdMmwdGFpc5CeviNRIKwc=";
+    hash = "sha256-6F2TNDEDi1sSmAPik1ULNp2qB6ZBPhqmFhaJHvQQm38=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-klxImN6Bp5/t6V0LfsmYNBvSzYq9Qz9dIU2mkvScx5k=";
+    hash = "sha256-kRIlCQLO8GDeuoxNrmYSHi+jJjCXFz9MXrErPdp8Ekg=";
   };
 
   nativeBuildInputs = [
