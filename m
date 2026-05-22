From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sglglot: 28.9.0 -> 30.8.0
Date: Fri, 22 May 2026 08:43:08 +0000
Message-ID: <522957.patch.d0e53aad28f9@nixpkgs.nixlore.dev>
In-Reply-To: <522957@nixpkgs.nixlore.dev>
References: <522957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522957/commits/d0e53aad28f95211bb89b08627154c0ec2fe4eb4
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tobymao/sqlglot/blob/main/CHANGELOG.md
Diff: https://github.com/tobymao/sqlglot/compare/v28.9.0...v30.8.0

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/sqlglot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlglot/default.nix b/pkgs/development/python-modules/sqlglot/default.nix
index 9c1e78387ffc..8242959a51a2 100644
--- a/pkgs/development/python-modules/sqlglot/default.nix
+++ b/pkgs/development/python-modules/sqlglot/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "sqlglot";
-  version = "28.9.0";
+  version = "30.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "sqlglot";
     owner = "tobymao";
     tag = "v${version}";
-    hash = "sha256-2AmHKGAoDF8w9k8VN9d25Js3UiSh8YNqdGRHN7VqRpw=";
+    hash = "sha256-N5eUcaJHRINbOyF23f3wfGTcSzpJ7/gcMtFFbhPRkcE=";
   };
 
   build-system = [
