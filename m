From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-language-server: 6.0.2 -> 6.0.3
Date: Mon, 02 Nov 2026 11:25:40 +0000
Message-ID: <582194.patch.62cece41edc9@nixpkgs.nixlore.dev>
In-Reply-To: <582194@nixpkgs.nixlore.dev>
References: <582194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582194/commits/62cece41edc9b40f32c3fe7e875af6b033929074
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/typescript-language-server/typescript-language-server/compare/v6.0.2...v6.0.3

Changelog: https://github.com/typescript-language-server/typescript-language-server/releases/tag/v6.0.3
---
 pkgs/by-name/ty/typescript-language-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
index 2df906a9e92b..92d62946f2f9 100644
--- a/pkgs/by-name/ty/typescript-language-server/package.nix
+++ b/pkgs/by-name/ty/typescript-language-server/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typescript-language-server";
-  version = "6.0.2";
+  version = "6.0.3";
 
   src = fetchFromGitHub {
     owner = "typescript-language-server";
     repo = "typescript-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3wZYxzN0yGmofpufw4IjPkQGQe70U58ZZ9zrqamqe7s=";
+    hash = "sha256-FOsOphQWtSKnUY87zEtAA5mdMmwdGFpc5CeviNRIKwc=";
   };
 
   patches = [
@@ -35,8 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
-    fetcherVersion = 4;
-    hash = "sha256-xR/EF60lVBsITKgH7wCM2wHM46PFQevD51KfCENSUH4=";
+    fetcherVersion = 5;
+    hash = "sha256-klxImN6Bp5/t6V0LfsmYNBvSzYq9Qz9dIU2mkvScx5k=";
   };
 
   nativeBuildInputs = [
