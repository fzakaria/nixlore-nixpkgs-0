From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyquerylist: 0-unstable-2025-03-03 -> 0.4
Date: Sun, 05 Oct 2025 11:33:25 +0000
Message-ID: <448823.patch.8cc27eacd2ab@nixpkgs.nixlore.dev>
In-Reply-To: <448823@nixpkgs.nixlore.dev>
References: <448823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448823/commits/8cc27eacd2abb0a7bff920157c22189d66aaf62a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyquerylist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
index af03588470e7..d092ef727d2e 100644
--- a/pkgs/development/python-modules/pyquerylist/default.nix
+++ b/pkgs/development/python-modules/pyquerylist/default.nix
@@ -13,7 +13,7 @@
 }:
 buildPythonPackage {
   pname = "pyquerylist";
-  version = "0-unstable-2025-03-03";
+  version = "0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
