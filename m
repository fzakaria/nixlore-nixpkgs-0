From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: 2.18.7 -> 2.19.1
Date: Wed, 20 Aug 2025 19:31:01 +0000
Message-ID: <435368.patch.f03992e7ef4a@nixpkgs.nixlore.dev>
In-Reply-To: <435368@nixpkgs.nixlore.dev>
References: <435368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435368/commits/f03992e7ef4a52577b6e7fc928cd0f4f7d66f6a0
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ansible/ansible/blob/v2.19.0/changelogs/CHANGELOG-v2.19.rst
---
 pkgs/development/python-modules/ansible/core.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 12a897f95e98..db257a1a51db 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -32,15 +32,15 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.18.7";
+  version = "2.19.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
+  disabled = pythonOlder "3.12";
 
   src = fetchPypi {
     pname = "ansible_core";
     inherit version;
-    hash = "sha256-GhKb+fzV3KKxfoPOdxR+4vvDxRpJWJcBUol8xbbQquc=";
+    hash = "sha256-r/0zs40ytXz8LNba86r8s4QpcDnkxWABlqLumqAnt10=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
