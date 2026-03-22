From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodbus-repl: add tabulate to pythonRelaxDeps
Date: Sun, 22 Mar 2026 20:50:23 +0000
Message-ID: <502304.patch.9894b0ce50b3@nixpkgs.nixlore.dev>
In-Reply-To: <502304@nixpkgs.nixlore.dev>
References: <502304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502304/commits/9894b0ce50b3cc367ccc43bc83932ad1538b449b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodbus-repl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pymodbus-repl/default.nix b/pkgs/development/python-modules/pymodbus-repl/default.nix
index be7d58e3a980..c9580da4e7dc 100644
--- a/pkgs/development/python-modules/pymodbus-repl/default.nix
+++ b/pkgs/development/python-modules/pymodbus-repl/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [
+    "tabulate"
     "typer"
   ];
 
