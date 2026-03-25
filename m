From: "Wim de With" <wf@dewith.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ansible-pylibssh: 1.3.0 -> 1.4.0
Date: Wed, 25 Mar 2026 13:16:27 +0000
Message-ID: <503368.patch.295f40bb117d@nixpkgs.nixlore.dev>
In-Reply-To: <503368@nixpkgs.nixlore.dev>
References: <503368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503368/commits/295f40bb117d2a818aabbfc733a0a5789c7175f3
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-pylibssh/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
index 39c1601b0a89..fe831c650b67 100644
--- a/pkgs/development/python-modules/ansible-pylibssh/default.nix
+++ b/pkgs/development/python-modules/ansible-pylibssh/default.nix
@@ -13,12 +13,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ansible-pylibssh";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-JD6hsJYrC2secXrA5p2sljbmHsZbNyYMMXsjYMbjDKc=";
+    pname = "ansible_pylibssh";
+    inherit (finalAttrs) version;
+    hash = "sha256-pItebbIQYrxiWFSOaj5DYwQ9QBKPDmt5Z3Slm2p9voI=";
   };
 
   build-system = [
