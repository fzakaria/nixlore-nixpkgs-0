From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python312Packages.mypy-boto3-batch: 1.39.0 -> 1.39.16
Date: Thu, 31 Jul 2025 08:20:04 +0000
Message-ID: <429779.patch.9d5884c77f5d@nixpkgs.nixlore.dev>
In-Reply-To: <429779@nixpkgs.nixlore.dev>
References: <429779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429779/commits/9d5884c77f5d02dd11224dd8223ccabd516932e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 89e7859e36a3..3cb362b8caf4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -166,8 +166,8 @@ rec {
       "sha256-thoMZE5unC2SsMvRGiCytIuXUMy195RiKqWqaWE2FiE=";
 
   mypy-boto3-batch =
-    buildMypyBoto3Package "batch" "1.39.0"
-      "sha256-chgUvwO3pGIZweFagSOhqrwGgHMLrX9jxiynmF2/dlA=";
+    buildMypyBoto3Package "batch" "1.39.16"
+      "sha256-kg+uxgSMVoc1FlbAUJY8nFe0n50VcM+CwQDhL2nJeHk=";
 
   mypy-boto3-billingconductor =
     buildMypyBoto3Package "billingconductor" "1.39.0"
