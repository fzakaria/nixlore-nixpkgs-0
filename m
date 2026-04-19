From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tigervnc: 1.16.1 -> 1.16.2
Date: Sun, 19 Apr 2026 15:48:43 +0000
Message-ID: <511470.patch.7b8917ee0499@nixpkgs.nixlore.dev>
In-Reply-To: <511470@nixpkgs.nixlore.dev>
References: <511470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511470/commits/7b8917ee0499d473cd7cebd8b89ae2b9209c087d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #504037 / CVE-2026-34352

https://github.com/TigerVNC/tigervnc/compare/v1.16.1...v1.16.2
(cherry picked from commit d0ce9ae0705fa8e3e8695bf3f85a0ed0b9efa2bd)
---
 pkgs/by-name/ti/tigervnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 2c83b525136d..2deb1e4a7555 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -33,14 +33,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.16.1";
+  version = "1.16.2";
   pname = "tigervnc";
 
   src = fetchFromGitHub {
     owner = "TigerVNC";
     repo = "tigervnc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mK9WjnAyEqikykCa6AzB6aB+QTZtxyCBmZV+rNbLxYM=";
+    hash = "sha256-yyJCtv48gKftyYND0v18qvh4gimxJt22vxiZBSNZ07U=";
   };
 
   postPatch =
