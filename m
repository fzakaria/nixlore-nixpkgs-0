From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-builder: 3.1.1 -> 3.2.0
Date: Wed, 14 Oct 2026 01:09:43 +0000
Message-ID: <573841.patch.fb5105988cb7@nixpkgs.nixlore.dev>
In-Reply-To: <573841@nixpkgs.nixlore.dev>
References: <573841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573841/commits/fb5105988cb7f06662470883c9e36f03171909ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-builder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-builder/default.nix b/pkgs/development/python-modules/ansible-builder/default.nix
index 8c124ac58914..c5bad2f4f63e 100644
--- a/pkgs/development/python-modules/ansible-builder/default.nix
+++ b/pkgs/development/python-modules/ansible-builder/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "ansible-builder";
-  version = "3.1.1";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ansible_builder";
     inherit version;
-    hash = "sha256-nYi8FazH0xBW0MUZFKYQLayOWtc/ny01upg3jIlxTtI=";
+    hash = "sha256-jNhjkBESeqpQRv1g5WrnU+tZkGG/ST7KLGt1xUz8YhI=";
   };
 
   patchPhase = ''
