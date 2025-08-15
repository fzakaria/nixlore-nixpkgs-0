From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: 2.18.4 -> 2.18.6
Date: Fri, 15 Aug 2025 13:31:33 +0000
Message-ID: <433983.patch.805634fdce08@nixpkgs.nixlore.dev>
In-Reply-To: <433983@nixpkgs.nixlore.dev>
References: <433983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433983/commits/805634fdce081698c69885aee9848121ce1601a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef9840dbd2a539ec42eb9233fb436180b2ec314c)
---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index aa8d8a850774..a70913be6ba8 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.18.4";
+  version = "2.18.6";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "ansible_core";
     inherit version;
-    hash = "sha256-4fj1wzVGNisO6TPglpo7o2S0hlFab6G8Jeu12V+OxfQ=";
+    hash = "sha256-JbsgzhUWobcweDGyY872hAQ7NyBxFGa9nUFk5f1XZVc=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
