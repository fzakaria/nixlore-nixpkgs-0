From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] getmail6: 6.20.02 -> 6.21.00
Date: Wed, 28 Oct 2026 22:23:18 +0000
Message-ID: <580258.patch.24df4575198f@nixpkgs.nixlore.dev>
In-Reply-To: <580258@nixpkgs.nixlore.dev>
References: <580258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580258/commits/24df4575198f39e078e11624dff74adda60a4eea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmail6/getmail6/compare/v6.20.02...v6.21.00

Changelog: https://github.com/getmail6/getmail6/blob/v6.21.00/docs/CHANGELOG
---
 pkgs/by-name/ge/getmail6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index 45160e516b9c..a4ad9664fb8a 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "getmail6";
-  version = "6.20.02";
+  version = "6.21.00";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getmail6";
     repo = "getmail6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wr/Hyua9SHVUBN8wSmhIral00AF9UcU7JqlN99WRiRw=";
+    hash = "sha256-W+DJ9gh68sZbmrDjFn1iHhcBrsW/MVQOiHRe4OCwYSY=";
   };
 
   build-system = with python3.pkgs; [
