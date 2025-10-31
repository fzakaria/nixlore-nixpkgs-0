From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-connector-python: unpin cffi
Date: Fri, 31 Oct 2025 16:47:40 +0000
Message-ID: <457301.patch.5317c870cc93@nixpkgs.nixlore.dev>
In-Reply-To: <457301@nixpkgs.nixlore.dev>
References: <457301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457301/commits/5317c870cc937e2e3700ba571d69972d0d769690
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowflake-connector-python/default.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index c0f0b7773b8b..19e472e14af2 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -72,6 +72,7 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "cffi"
     "pyopenssl"
   ];
 
