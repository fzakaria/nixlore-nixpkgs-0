From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.pytest-celery: fix typo
Date: Fri, 03 Oct 2025 09:58:05 +0000
Message-ID: <448189.patch.86b774ab394d@nixpkgs.nixlore.dev>
In-Reply-To: <448189@nixpkgs.nixlore.dev>
References: <448189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448189/commits/86b774ab394d71f066f7245154ece57fffa38a2c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-celery/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-celery/default.nix b/pkgs/development/python-modules/pytest-celery/default.nix
index 568159010c9d..0249bc8dbfe8 100644
--- a/pkgs/development/python-modules/pytest-celery/default.nix
+++ b/pkgs/development/python-modules/pytest-celery/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  buildInput = [ pytest ];
+  buildInputs = [ pytest ];
 
   dependencies = [
     (celery.overridePythonAttrs { doCheck = false; })
