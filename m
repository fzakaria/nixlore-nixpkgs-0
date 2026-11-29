From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible: 14.6.0 -> 15.0.0
Date: Sun, 29 Nov 2026 04:22:41 +0000
Message-ID: <594881.patch.14d557a8e24d@nixpkgs.nixlore.dev>
In-Reply-To: <594881@nixpkgs.nixlore.dev>
References: <594881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594881/commits/14d557a8e24d940d51ee13401c08b61372be0527
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index a4533d83bed1..1d3bdc09a03d 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -24,7 +24,7 @@
 
 let
   pname = "ansible";
-  version = "14.6.0";
+  version = "15.0.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -32,7 +32,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-R80BP0tkYvFbZUhdCbcTrmRpcDZzMHjwYj9japT130U=";
+    hash = "sha256-KHGPwICnUOtPq6qH6DfOj79pL4zn6Sn5P40p38hTDEM=";
   };
 
   # we make ansible-core depend on ansible, not the other way around,
