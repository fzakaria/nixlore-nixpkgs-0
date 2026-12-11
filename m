From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getmail6: 6.21.03 -> 6.21.04
Date: Fri, 11 Dec 2026 00:03:03 +0000
Message-ID: <600562.patch.7a622e1c5ca5@nixpkgs.nixlore.dev>
In-Reply-To: <600562@nixpkgs.nixlore.dev>
References: <600562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600562/commits/7a622e1c5ca55bfc9287ae1ca9b70a9f9627b18a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmail6/getmail6/compare/v6.21.03...v6.21.04

Changelog: https://github.com/getmail6/getmail6/blob/v6.21.04/docs/CHANGELOG
---
 pkgs/by-name/ge/getmail6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index 561b68bf1f31..52b152f732f8 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "getmail6";
-  version = "6.21.03";
+  version = "6.21.04";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getmail6";
     repo = "getmail6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EmHNJ0dVL11AurXhAAChNqiOvcz4qxG779so4ijuQmk=";
+    hash = "sha256-UQEbY/lWrf5miHyW3enkBqk39TePzZIClg+NY8ulzAs=";
   };
 
   build-system = with python3.pkgs; [
