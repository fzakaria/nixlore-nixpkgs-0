From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.open-interpreter: mark broken
Date: Thu, 05 Mar 2026 06:12:23 +0000
Message-ID: <496794.patch.4620023790de@nixpkgs.nixlore.dev>
In-Reply-To: <496794@nixpkgs.nixlore.dev>
References: <496794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496794/commits/4620023790de01f3dae1f922dd54835462c379df
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/open-interpreter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/open-interpreter/default.nix b/pkgs/development/python-modules/open-interpreter/default.nix
index 6ba57d82594f..b8dc9e30c2ae 100644
--- a/pkgs/development/python-modules/open-interpreter/default.nix
+++ b/pkgs/development/python-modules/open-interpreter/default.nix
@@ -112,6 +112,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
+    broken = true;
     description = "OpenAI's Code Interpreter in your terminal, running locally";
     homepage = "https://github.com/KillianLucas/open-interpreter";
     license = lib.licenses.mit;
