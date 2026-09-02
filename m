From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/93] python3Packages.sixel: fix pname
Date: Wed, 02 Sep 2026 20:40:49 +0000
Message-ID: <559280.patch.1c55805e47ed@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/1c55805e47ed1aa2d09e775bb0c02aa96e239f14
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sixel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sixel/default.nix b/pkgs/development/python-modules/sixel/default.nix
index fe114a76ad77..3903d72c54e3 100644
--- a/pkgs/development/python-modules/sixel/default.nix
+++ b/pkgs/development/python-modules/sixel/default.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "python-sixel";
+  pname = "sixel";
   version = "0.2.0";
   pyproject = true;
 
