From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pynecil: depends on bluetooth-adapters
Date: Fri, 27 Mar 2026 18:24:18 +0000
Message-ID: <504187.patch.13a157bfc2f8@nixpkgs.nixlore.dev>
In-Reply-To: <504187@nixpkgs.nixlore.dev>
References: <504187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504187/commits/13a157bfc2f89bc25f8d26322c5745bcb64fb4d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynecil/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pynecil/default.nix b/pkgs/development/python-modules/pynecil/default.nix
index 0e39c26f2e61..40e6aadba1f3 100644
--- a/pkgs/development/python-modules/pynecil/default.nix
+++ b/pkgs/development/python-modules/pynecil/default.nix
@@ -2,6 +2,7 @@
   aiohttp,
   bleak,
   bleak-retry-connector,
+  bluetooth-adapters,
   buildPythonPackage,
   fetchFromGitHub,
   hatch-regex-commit,
@@ -33,6 +34,7 @@ buildPythonPackage rec {
     aiohttp
     bleak
     bleak-retry-connector
+    bluetooth-adapters
   ];
 
   pythonImportsCheck = [ "pynecil" ];
