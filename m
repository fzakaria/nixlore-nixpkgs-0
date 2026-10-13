From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible: 14.4.0 -> 14.6.0
Date: Tue, 13 Oct 2026 02:06:26 +0000
Message-ID: <573447.patch.022924bc2f41@nixpkgs.nixlore.dev>
In-Reply-To: <573447@nixpkgs.nixlore.dev>
References: <573447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573447/commits/022924bc2f41d549db0f9c1dcc1ba991f04899f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index 7736ffd30b7a..a4533d83bed1 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -24,7 +24,7 @@
 
 let
   pname = "ansible";
-  version = "14.4.0";
+  version = "14.6.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -32,7 +32,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8LO4hx1vTk7dfkd2OxgUSjLCFfc1VpvkTEmnDgSJNRk=";
+    hash = "sha256-R80BP0tkYvFbZUhdCbcTrmRpcDZzMHjwYj9japT130U=";
   };
 
   # we make ansible-core depend on ansible, not the other way around,
