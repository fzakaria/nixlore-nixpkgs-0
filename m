From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getmail6: 6.21.01 -> 6.21.02
Date: Wed, 18 Nov 2026 02:23:24 +0000
Message-ID: <589729.patch.b2ba44b206b5@nixpkgs.nixlore.dev>
In-Reply-To: <589729@nixpkgs.nixlore.dev>
References: <589729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589729/commits/b2ba44b206b51d17a95755e3a08e7cc36e6777fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmail6/getmail6/compare/v6.21.01...v6.21.02

Changelog: https://github.com/getmail6/getmail6/blob/v6.21.02/docs/CHANGELOG
---
 pkgs/by-name/ge/getmail6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index 0c4ed99d6122..7a04a16ba7bd 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "getmail6";
-  version = "6.21.01";
+  version = "6.21.02";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getmail6";
     repo = "getmail6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2OAhFVRC3FA6yMRYyxw3/jmjJQGcn/9UE/xNDoGtJmU=";
+    hash = "sha256-0e2HE1E6k70zEkYhG6s+jkP6mznPXp8SuRrrT/ZhuIc=";
   };
 
   build-system = with python3.pkgs; [
