From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] angr-management: 10.0.7 -> 10.0.8
Date: Thu, 03 Dec 2026 17:47:22 +0000
Message-ID: <597140.patch.00ab1b0342dc@nixpkgs.nixlore.dev>
In-Reply-To: <597140@nixpkgs.nixlore.dev>
References: <597140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597140/commits/00ab1b0342dc262ad4b11ad48bf164aea9420eea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/angr/angr-management/releases/tag/v10.0.8
---
 pkgs/by-name/an/angr-management/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index 1beb4651cc3b..23fb40300be9 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -12,14 +12,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "angr-management";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.7";
+  version = "10.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A+JIIF6Gvhx1PqF2mmwDZT6L0UpRcvggsjz0k51y1R0=";
+    hash = "sha256-ynZsGZxyHdIzq4wLwHzmnSNNkOm6SyFvskZF78ITkqM=";
   };
 
   pythonRelaxDeps = [
