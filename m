From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytest-markdown-docs: relax markdown-it-py dependency
Date: Sun, 25 Jan 2026 22:22:54 +0000
Message-ID: <483784.patch.4d48c003d443@nixpkgs.nixlore.dev>
In-Reply-To: <483784@nixpkgs.nixlore.dev>
References: <483784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483784/commits/4d48c003d443fbbb29e5a803b3704bf179ae6a22
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-markdown-docs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-markdown-docs/default.nix b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
index c13985c253b5..9bda25f1b61e 100644
--- a/pkgs/development/python-modules/pytest-markdown-docs/default.nix
+++ b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "markdown-it-py" ];
+
   dependencies = [
     markdown-it-py
     pytest
