From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tpm2-pytss: 3.0.0rc1 -> 3.0.0
Date: Fri, 28 Aug 2026 08:28:49 +0000
Message-ID: <557304.patch.99673f2f71d6@nixpkgs.nixlore.dev>
In-Reply-To: <557304@nixpkgs.nixlore.dev>
References: <557304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557304/commits/99673f2f71d61b871f349dcdd56fd75bcb4129d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 189e2efabd5b24945999fd67c6e22bb0610cd086)
---
 pkgs/development/python-modules/tpm2-pytss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index a389da6bef3d..80e85241175b 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -24,13 +24,13 @@ let
 in
 buildPythonPackage rec {
   pname = "tpm2-pytss";
-  version = "3.0.0rc1";
+  version = "3.0.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit version;
     pname = "tpm2_pytss";
-    hash = "sha256-9Wj7RKjcjCzPqlsA4PxgVGQBvqQKuANG2tMb/cI3ihE=";
+    hash = "sha256-wZPPGQi0gvk8SqRkEykg/jo31LnYAuJnl0/y3+N9RDM=";
   };
 
   patches = [
