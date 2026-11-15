From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cleanuparr: 2.10.12 -> 2.11.1
Date: Sun, 15 Nov 2026 06:58:45 +0000
Message-ID: <588491.patch.24b2710b83f3@nixpkgs.nixlore.dev>
In-Reply-To: <588491@nixpkgs.nixlore.dev>
References: <588491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588491/commits/24b2710b83f36806a434679a013803be657a07cb
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/cl/cleanuparr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
index 6f3da5772631..e76c7a89b5b7 100644
--- a/pkgs/by-name/cl/cleanuparr/package.nix
+++ b/pkgs/by-name/cl/cleanuparr/package.nix
@@ -12,7 +12,7 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "cleanuparr";
-  version = "2.10.12";
+  version = "2.11.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildDotnetModule (finalAttrs: {
     owner = "Cleanuparr";
     repo = "Cleanuparr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V3KnWvYNJzTCO6alLwAtuXD8e20q8FOf2IeBymBVen4=";
+    hash = "sha256-n0QuwQBPtuDbp+SCfpgv5p38FXDTi2gMCdzjyA0V/Ao=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
@@ -51,7 +51,7 @@ buildDotnetModule (finalAttrs: {
   npmDeps = fetchNpmDeps {
     name = "cleanuparr-npm-deps";
     src = "${finalAttrs.src}/code/frontend";
-    hash = "sha256-Asc1QdoU0xAYmwgOkOycvtjDKsA+DMvy52GDW7VzBnA=";
+    hash = "sha256-dVIrK9dplcG+T49AwlShOHZePbNumDwM94MQ+QMTIK4=";
   };
 
   preBuild = ''
