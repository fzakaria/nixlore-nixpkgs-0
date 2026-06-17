From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.bencode-py: fix pname
Date: Wed, 17 Jun 2026 20:52:37 +0000
Message-ID: <532778.patch.a8ea58d3664c@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/a8ea58d3664c38cb3e1400e268c84190d52025a8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bencode-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bencode-py/default.nix b/pkgs/development/python-modules/bencode-py/default.nix
index 5d1293e6e9e5..0f0c09680d8a 100644
--- a/pkgs/development/python-modules/bencode-py/default.nix
+++ b/pkgs/development/python-modules/bencode-py/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 buildPythonPackage (finalAttrs: {
-  pname = "beconde-py";
+  pname = "bencode-py";
   version = "4.0.0";
   pyproject = true;
 
