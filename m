From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: 2.22.0 -> 2.22.1
Date: Wed, 02 Dec 2026 09:21:16 +0000
Message-ID: <596515.patch.c148bdfdfa10@nixpkgs.nixlore.dev>
In-Reply-To: <596515@nixpkgs.nixlore.dev>
References: <596515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596515/commits/c148bdfdfa10506bcc58b8a0c2c4a4e7eb09b2d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 227db1f34b4c..e91988f592da 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ansible-core";
-  version = "2.22.0";
+  version = "2.22.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     owner = "ansible";
     repo = "ansible";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nmK1C7QLQUJLOxihWGedNrHpYtSkEDIL4O+jIcQOvrE=";
+    hash = "sha256-LSv6e2/tFfTCOPuMbtw8v0pPGIiwtM02m+7VyanuXKc=";
   };
 
   postPatch = ''
