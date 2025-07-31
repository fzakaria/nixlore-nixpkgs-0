From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python3Packages.uplc: add aciceri as maintainer
Date: Thu, 31 Jul 2025 14:08:23 +0000
Message-ID: <429859.patch.e56eaf00471c@nixpkgs.nixlore.dev>
In-Reply-To: <429859@nixpkgs.nixlore.dev>
References: <429859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429859/commits/e56eaf00471cb43a92b4e22b5869339557ba556b
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uplc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
index dfd78c86af0f..02970d581f6c 100644
--- a/pkgs/development/python-modules/uplc/default.nix
+++ b/pkgs/development/python-modules/uplc/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     description = "Python implementation of untyped plutus language core";
     homepage = "https://github.com/OpShin/uplc";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ aciceri ];
     mainProgram = "opshin";
   };
 }
