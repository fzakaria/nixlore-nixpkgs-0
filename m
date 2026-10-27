From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.asciitree: add pythonImportsCheck
Date: Tue, 27 Oct 2026 10:25:55 +0000
Message-ID: <579615.patch.dc3e388af8a8@nixpkgs.nixlore.dev>
In-Reply-To: <579615@nixpkgs.nixlore.dev>
References: <579615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579615/commits/dc3e388af8a815f08dcab5ae36a36a4af027af06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asciitree/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asciitree/default.nix b/pkgs/development/python-modules/asciitree/default.nix
index 029e372f2486..9da43aeeafb8 100644
--- a/pkgs/development/python-modules/asciitree/default.nix
+++ b/pkgs/development/python-modules/asciitree/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "asciitree" ];
+
   meta = {
     description = "Draws ASCII trees";
     homepage = "https://github.com/mbr/asciitree";
