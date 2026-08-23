From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.libvalkey: 4.0.1 -> 4.1.0
Date: Sun, 23 Aug 2026 23:50:56 +0000
Message-ID: <555900.patch.a910fbf5ed1b@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/a910fbf5ed1b356a5ab010671317a25e727bd4bf
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/valkey-io/libvalkey-py/compare/v4.0.1...v4.1.0

Changelog: https://github.com/valkey-io/libvalkey-py/releases/tag/v4.1.0
---
 pkgs/development/python-modules/libvalkey/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/libvalkey/default.nix b/pkgs/development/python-modules/libvalkey/default.nix
index 06a80ff2db52..20ccf0cbfa98 100644
--- a/pkgs/development/python-modules/libvalkey/default.nix
+++ b/pkgs/development/python-modules/libvalkey/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "libvalkey";
-  version = "4.0.1";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     repo = "libvalkey-py";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-tOq4SC9xA1rXfclqIzseedu7lyQ+7ZcVy/4ELTAorJ4=";
+    hash = "sha256-L8qbJxMbYL/0fujzm5aRQAD/gm8UO8USgiwsLeMs6Ag=";
   };
 
   build-system = [ setuptools ];
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   meta = {
-    changelog = "https://github.com/valkey-io/libvalkey-py/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/valkey-io/libvalkey-py/releases/tag/${finalAttrs.src.tag}";
     description = "Python wrapper for libvalkey";
     homepage = "https://github.com/valkey-io/libvalkey-py";
     license = lib.licenses.mit;
