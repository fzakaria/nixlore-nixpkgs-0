From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybluez: unstable-2022-01-28 -> 0.23
Date: Mon, 25 Aug 2025 08:39:50 +0000
Message-ID: <436722.patch.362cf75fac82@nixpkgs.nixlore.dev>
In-Reply-To: <436722@nixpkgs.nixlore.dev>
References: <436722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436722/commits/362cf75fac82479bb9e6def4c69312d81fb5cac8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybluez/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybluez/default.nix b/pkgs/development/python-modules/pybluez/default.nix
index 3f9ae13c516b..bffe15e40a69 100644
--- a/pkgs/development/python-modules/pybluez/default.nix
+++ b/pkgs/development/python-modules/pybluez/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "pybluez";
-  version = "unstable-2022-01-28";
+  version = "0.23";
   format = "setuptools";
 
   src = fetchFromGitHub {
