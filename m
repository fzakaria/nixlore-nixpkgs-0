From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-backup: 0.64.0 -> 0.64.2
Date: Mon, 20 Jul 2026 04:10:03 +0000
Message-ID: <543696.patch.e3afe393d7c6@nixpkgs.nixlore.dev>
In-Reply-To: <543696@nixpkgs.nixlore.dev>
References: <543696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543696/commits/e3afe393d7c6b20d38c5a0953d419198d5e90e7d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/josegonzalez/python-github-backup/compare/0.64.0...0.64.2

Changelog: https://github.com/josegonzalez/python-github-backup/blob/0.64.2/CHANGES.rst
---
 pkgs/by-name/gi/github-backup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-backup/package.nix b/pkgs/by-name/gi/github-backup/package.nix
index 6cccde5e58e8..85bc5b59da9e 100644
--- a/pkgs/by-name/gi/github-backup/package.nix
+++ b/pkgs/by-name/gi/github-backup/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "github-backup";
-  version = "0.64.0";
+  version = "0.64.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "josegonzalez";
     repo = "python-github-backup";
     tag = finalAttrs.version;
-    hash = "sha256-UPHwohx2qN/vT5a1Km0UqW2SB7br6yAZJ1xKYKX4H70=";
+    hash = "sha256-IO16n+Lx5igICbc0T6Nuir+I/nVBO6qlx+ILVWpYamo=";
   };
 
   build-system = with python3Packages; [
