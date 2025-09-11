From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopengltk: 0.0.4 -> 7ede18e
Date: Thu, 11 Sep 2025 10:27:44 +0000
Message-ID: <442011.patch.f54cac8a4cbb@nixpkgs.nixlore.dev>
In-Reply-To: <442011@nixpkgs.nixlore.dev>
References: <442011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442011/commits/f54cac8a4cbbf9198c3e1005b12b596dc0497ccc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopengltk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyopengltk/default.nix b/pkgs/development/python-modules/pyopengltk/default.nix
index b50780336e50..c8e71b12a00e 100644
--- a/pkgs/development/python-modules/pyopengltk/default.nix
+++ b/pkgs/development/python-modules/pyopengltk/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pyopengltk";
-  version = "0.0.4";
+  version = "7ede18e";
   pyproject = true;
 
   src = fetchFromGitHub {
