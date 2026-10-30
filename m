From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.githubkit: 0.16.0 -> 0.17.0
Date: Fri, 30 Oct 2026 15:55:41 +0000
Message-ID: <581030.patch.2a72d8a06745@nixpkgs.nixlore.dev>
In-Reply-To: <581030@nixpkgs.nixlore.dev>
References: <581030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581030/commits/2a72d8a06745b4c7edbefbe9f6e56081d2eb174f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yanyongyu/githubkit/compare/v0.16.0...v0.17.0

Changelog: https://github.com/yanyongyu/githubkit/releases/tag/v0.17.0
---
 .../python-modules/githubkit/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index cec502150499..74eb052c6003 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -44,44 +44,44 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "githubkit";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yanyongyu";
     repo = "githubkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zVUJWwmRx/2phkDWwWyazhPdwthsMMcE0S7E4R1TebQ=";
+    hash = "sha256-B7E6UioiZArydnmTZmA8DJ0FDkoB362T/u+74iq3MEM=";
   };
 
   passthru.schemas = {
     githubkit-schemas = mkGithubkitSchema {
       pname = "githubkit-schemas";
-      version = "26.6.14";
+      version = "26.10.28";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-2022-11-28 = mkGithubkitSchema {
       pname = "githubkit-schemas-2022-11-28";
-      version = "26.6.14";
+      version = "26.10.28";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-2026-03-10 = mkGithubkitSchema {
       pname = "githubkit-schemas-2026-03-10";
-      version = "26.6.14";
+      version = "26.10.28";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-ghec-2022-11-28 = mkGithubkitSchema {
       pname = "githubkit-schemas-ghec-2022-11-28";
-      version = "26.6.14";
+      version = "26.10.28";
       inherit (finalAttrs) src;
     };
 
     githubkit-schemas-ghec-2026-03-10 = mkGithubkitSchema {
       pname = "githubkit-schemas-ghec-2026-03-10";
-      version = "26.6.14";
+      version = "26.10.28";
       inherit (finalAttrs) src;
     };
   };
