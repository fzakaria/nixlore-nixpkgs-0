From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.9.8 -> 0.9.9
Date: Mon, 12 Oct 2026 22:36:26 +0000
Message-ID: <573408.patch.39dc443a8713@nixpkgs.nixlore.dev>
In-Reply-To: <573408@nixpkgs.nixlore.dev>
References: <573408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573408/commits/39dc443a8713a0c8e2efc88b824cacc9b9de684f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.9.8...0.9.9

Changelog: https://github.com/trufae/parla/releases/tag/0.9.9
---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index cbbf2efeb413..6637dc9854e0 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.9.8";
+  version = "0.9.9";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-7A77iywQfi+C1s6gZhrYPyHykUSOEd/bDGHjDT+vEvA=";
+    hash = "sha256-GkJ5xIIRWkm9RMNDmUXJMPlcOfO0VQnHDUlMs4dvYm8=";
   };
 
   nativeBuildInputs = [
