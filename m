From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ansible-core: 2.19.3 -> 2.19.4
Date: Fri, 07 Nov 2025 03:16:25 +0000
Message-ID: <459345.patch.74f658bd1b05@nixpkgs.nixlore.dev>
In-Reply-To: <459345@nixpkgs.nixlore.dev>
References: <459345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459345/commits/74f658bd1b05dcd19b9828c428b636dc9dcc7b04
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ansible/ansible/compare/v2.19.3...v2.19.4

Changelog: https://github.com/ansible/ansible/blob/v2.19.4/changelogs/CHANGELOG-v2.19.rst
---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 0b948d7236db..fd96ee93aaa1 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pname = "ansible-core";
   # IMPORTANT: When bumping the minor version (2.XX.0 - the XX), please update pinned package in pkgs/top-level/all-packages.nix
   # There are pinned packages called ansible_2_XX, create a new one with the previous minor version and then update the version here
-  version = "2.19.3";
+  version = "2.19.4";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     owner = "ansible";
     repo = "ansible";
     tag = "v${version}";
-    hash = "sha256-/Eoq0ixAWoDvrHnxXgDth5TUKZzUDxDTzTDzjSUPugk=";
+    hash = "sha256-TjafUlPKuxpXrfREK65D88SoGThGBzpbfCHr0ZkviI0=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
