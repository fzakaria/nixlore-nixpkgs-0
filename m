From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.niaaml: relax typer
Date: Sat, 27 Sep 2025 19:43:19 +0000
Message-ID: <446752.patch.e08109d41a43@nixpkgs.nixlore.dev>
In-Reply-To: <446752@nixpkgs.nixlore.dev>
References: <446752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446752/commits/e08109d41a43cf39806c530057243edc0c297f12
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niaaml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/niaaml/default.nix b/pkgs/development/python-modules/niaaml/default.nix
index 04d9b221cd39..3140d7eed19a 100644
--- a/pkgs/development/python-modules/niaaml/default.nix
+++ b/pkgs/development/python-modules/niaaml/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "numpy"
     "pandas"
+    "typer"
   ];
 
   nativeBuildInputs = [
