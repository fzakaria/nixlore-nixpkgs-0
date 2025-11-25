From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchao: fix pname
Date: Tue, 25 Nov 2025 07:16:03 +0000
Message-ID: <464828.patch.1a52dc277a88@nixpkgs.nixlore.dev>
In-Reply-To: <464828@nixpkgs.nixlore.dev>
References: <464828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464828/commits/1a52dc277a881a9bd169fa7cb6e99bb99a23bdb1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchao/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index e2a21306f432..48a8f34a9817 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -31,7 +31,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "ao";
+  pname = "torchao";
   version = "0.14.1";
   pyproject = true;
 
