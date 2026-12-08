From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.githubkit: 0.17.0 -> 0.17.1
Date: Tue, 08 Dec 2026 18:57:39 +0000
Message-ID: <599535.patch.4d8bce6c3378@nixpkgs.nixlore.dev>
In-Reply-To: <599535@nixpkgs.nixlore.dev>
References: <599535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599535/commits/4d8bce6c33785377a44db69cd1711aff6c053bc7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yanyongyu/githubkit/compare/v0.17.0...v0.17.1

Changelog: https://github.com/yanyongyu/githubkit/releases/tag/v0.17.1
---
 .../python-modules/githubkit/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 74eb052c6003..84f0b8762ccb 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -44,44 +44,44 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "githubkit";
-  version = "0.17.0";
+  version = "0.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yanyongyu";
     repo = "githubkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B7E6UioiZArydnmTZmA8DJ0FDkoB362T/u+74iq3MEM=";
+    hash = "sha256-5jL5nJK4hiq5Db4J5RZsMH7b0fGKFNOUJu2zKaHCyKI=";
   };
 
   passthru.schemas = {
     githubkit-schemas = mkGithubkitSchema {
       pname = "githubkit-schemas";
-      version = "26.10.28";
+      version = "26.11.5";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-2022-11-28 = mkGithubkitSchema {
       pname = "githubkit-schemas-2022-11-28";
-      version = "26.10.28";
+      version = "26.11.5";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-2026-03-10 = mkGithubkitSchema {
       pname = "githubkit-schemas-2026-03-10";
-      version = "26.10.28";
+      version = "26.11.5";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-ghec-2022-11-28 = mkGithubkitSchema {
       pname = "githubkit-schemas-ghec-2022-11-28";
-      version = "26.10.28";
+      version = "26.11.5";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-ghec-2026-03-10 = mkGithubkitSchema {
       pname = "githubkit-schemas-ghec-2026-03-10";
-      version = "26.10.28";
+      version = "26.11.5";
       inherit (finalAttrs) src;
     };
   };
