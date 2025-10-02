From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] typescript: 5.9.2 -> 5.9.3
Date: Thu, 02 Oct 2025 11:57:03 +0000
Message-ID: <447976.patch.9dafcb91a217@nixpkgs.nixlore.dev>
In-Reply-To: <447976@nixpkgs.nixlore.dev>
References: <447976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447976/commits/9dafcb91a217627f2ec68f840510b0a8c539c181
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/TypeScript/compare/v5.9.2...v5.9.3
---
 pkgs/by-name/ty/typescript/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
index 82d871005ba5..b4c2d3277164 100644
--- a/pkgs/by-name/ty/typescript/package.nix
+++ b/pkgs/by-name/ty/typescript/package.nix
@@ -8,20 +8,20 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "typescript";
-  version = "5.9.2";
+  version = "5.9.3";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "TypeScript";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w37DtnNRs0OH4HRu/sb/h1US9am4aQ0nTkJnjKu457U=";
+    hash = "sha256-OVsvlHtYZhoCtTxdZO6mhVPpIICWEt1Q92Jqrf95jyM=";
   };
 
   patches = [
     ./disable-dprint-dstBundler.patch
   ];
 
-  npmDepsHash = "sha256-6mgCLPy73xblP8ltikrKGHFmvQJncLetQWx32HqQ43U=";
+  npmDepsHash = "sha256-4ft5168ru+aGPvZAxASQ4wkjtfNG2e0sNhJTedbiKQA=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
