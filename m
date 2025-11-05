From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.ansible-core: 2.19.4 -> 2.20.0
Date: Wed, 05 Nov 2025 20:20:56 +0000
Message-ID: <458928.patch.ed1517d3c6ae@nixpkgs.nixlore.dev>
In-Reply-To: <458928@nixpkgs.nixlore.dev>
References: <458928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458928/commits/ed1517d3c6ae79f3c433bf5ac69967818978e1be
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ansible/ansible/blob/v2.20.0/changelogs/CHANGELOG-v2.20.rst
---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index fd96ee93aaa1..0f935f6371d5 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pname = "ansible-core";
   # IMPORTANT: When bumping the minor version (2.XX.0 - the XX), please update pinned package in pkgs/top-level/all-packages.nix
   # There are pinned packages called ansible_2_XX, create a new one with the previous minor version and then update the version here
-  version = "2.19.4";
+  version = "2.20.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     owner = "ansible";
     repo = "ansible";
     tag = "v${version}";
-    hash = "sha256-TjafUlPKuxpXrfREK65D88SoGThGBzpbfCHr0ZkviI0=";
+    hash = "sha256-4kTBzDHDfdHR/W4edxrGtWhg6TRLMtdEgUZYcn8cFQg=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
