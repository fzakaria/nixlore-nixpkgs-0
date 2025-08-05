From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.fnv-hash-fast: relax fnvhash constraint
Date: Tue, 05 Aug 2025 02:52:42 +0000
Message-ID: <431074.patch.9589985109df@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/9589985109df57a6b29c1e76b7830ba4a6dbf637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fnv-hash-fast/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fnv-hash-fast/default.nix b/pkgs/development/python-modules/fnv-hash-fast/default.nix
index ec767a4a1620..98ad5d699e0a 100644
--- a/pkgs/development/python-modules/fnv-hash-fast/default.nix
+++ b/pkgs/development/python-modules/fnv-hash-fast/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
 
   dependencies = [ fnvhash ];
 
+  pythonRelaxDeps = [ "fnvhash" ];
+
   pythonImportsCheck = [ "fnv_hash_fast" ];
 
   nativeCheckInputs = [
