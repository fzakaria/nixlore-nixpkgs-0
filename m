From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyquerylist: 0-unstable-2025-03-03 -> 0.4
Date: Tue, 02 Sep 2025 06:15:26 +0000
Message-ID: <439432.patch.ee77586f0590@nixpkgs.nixlore.dev>
In-Reply-To: <439432@nixpkgs.nixlore.dev>
References: <439432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439432/commits/ee77586f0590b2cf73afecebb8d0b0bd44427cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyquerylist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyquerylist/default.nix b/pkgs/development/python-modules/pyquerylist/default.nix
index 17560e05400f..af8e2af22709 100644
--- a/pkgs/development/python-modules/pyquerylist/default.nix
+++ b/pkgs/development/python-modules/pyquerylist/default.nix
@@ -13,7 +13,7 @@
 }:
 buildPythonPackage rec {
   pname = "pyquerylist";
-  version = "0-unstable-2025-03-03";
+  version = "0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
