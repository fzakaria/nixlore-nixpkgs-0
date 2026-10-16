From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.busylight-core: 2.4.0 -> 2.5.0
Date: Fri, 16 Oct 2026 20:19:27 +0000
Message-ID: <574967.patch.3b59907ddcde@nixpkgs.nixlore.dev>
In-Reply-To: <574967@nixpkgs.nixlore.dev>
References: <574967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574967/commits/3b59907ddcdee69127d6862e0b863dd05dc702df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JnyJny/busylight/compare/busylight-core/v2.4.0...busylight-core/v2.5.0

Changelog: https://github.com/JnyJny/busylight/blob/busylight-core/v2.5.0/packages/busylight-core/CHANGELOG.md
---
 pkgs/development/python-modules/busylight-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/busylight-core/default.nix b/pkgs/development/python-modules/busylight-core/default.nix
index 173f676bb41b..5a38f1ac9e99 100644
--- a/pkgs/development/python-modules/busylight-core/default.nix
+++ b/pkgs/development/python-modules/busylight-core/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "busylight-core";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JnyJny";
     repo = "busylight";
     tag = "busylight-core/v${finalAttrs.version}";
-    hash = "sha256-m7ZxZkaWnkQV/KZ/xm3+uSfftL1V5Lxolx2lB63Mzyk=";
+    hash = "sha256-0+RkuLTYrLa0siVn3kMSompTNyR1dPoMb6RGzZNlOlQ=";
     rootDir = "packages/busylight-core";
   };
 
