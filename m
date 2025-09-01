From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.firedrake-fiat: fix pname
Date: Mon, 01 Sep 2025 22:51:42 +0000
Message-ID: <439362.patch.a9d8bca30c5e@nixpkgs.nixlore.dev>
In-Reply-To: <439362@nixpkgs.nixlore.dev>
References: <439362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439362/commits/a9d8bca30c5ea5529ac8b5216fb5d02abb38203f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firedrake-fiat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
index 10f348818690..9c3d2aa279bd 100644
--- a/pkgs/development/python-modules/firedrake-fiat/default.nix
+++ b/pkgs/development/python-modules/firedrake-fiat/default.nix
@@ -14,7 +14,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "firdrake-fiat";
+  pname = "firedrake-fiat";
   version = "2025.4.0";
   pyproject = true;
 
