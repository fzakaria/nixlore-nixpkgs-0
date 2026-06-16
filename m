From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scalar-fastapi: 1.8.2 -> release-2026-07-08-8cbf82d
Date: Tue, 16 Jun 2026 19:43:31 +0000
Message-ID: <532434.patch.ecf88ab089e2@nixpkgs.nixlore.dev>
In-Reply-To: <532434@nixpkgs.nixlore.dev>
References: <532434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532434/commits/ecf88ab089e2c850e15a623176944bc9a74e6120
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scalar-fastapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scalar-fastapi/default.nix b/pkgs/development/python-modules/scalar-fastapi/default.nix
index 58349c71b6d4..2e3cbca1b892 100644
--- a/pkgs/development/python-modules/scalar-fastapi/default.nix
+++ b/pkgs/development/python-modules/scalar-fastapi/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "scalar-fastapi";
-  version = "1.8.2";
+  version = "release-2026-07-08-8cbf82d";
   pyproject = true;
 
   src = fetchFromGitHub {
