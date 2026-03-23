From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] diofant: remove suhr from contributors
Date: Mon, 23 Mar 2026 07:52:08 +0000
Message-ID: <502465.patch.9d5e2be9c849@nixpkgs.nixlore.dev>
In-Reply-To: <502465@nixpkgs.nixlore.dev>
References: <502465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502465/commits/9d5e2be9c849e228b7f2053fac46e70bcf7e078b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sigmanificient <edhyjox@gmail.com>
---
 pkgs/development/python-modules/diofant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index 41d176a7b929..5a4e475d7645 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -72,6 +72,6 @@ buildPythonPackage rec {
     description = "Python CAS library";
     homepage = "https://github.com/diofant/diofant";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ suhr ];
+    maintainers = [ ];
   };
 }
