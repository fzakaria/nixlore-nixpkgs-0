From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.langchain-tests: relax pytest & vcrpy constraint
Date: Sat, 13 Dec 2025 22:11:42 +0000
Message-ID: <470554.patch.19af444baa1a@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554/commits/19af444baa1a61624387366956d8325c9b4cc62b
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-tests/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 15356490fd7a..bb08244095a2 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -48,7 +48,9 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "pytest"
     "syrupy"
+    "vcrpy"
   ];
 
   dependencies = [
