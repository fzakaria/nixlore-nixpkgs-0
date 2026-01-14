From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] xcat: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:40 +0000
Message-ID: <479981.patch.bece4bcde95d@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/bece4bcde95dcf1090afbd88cac42d72db786a3a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcat/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcat/package.nix b/pkgs/by-name/xc/xcat/package.nix
index cff20eecb07c..728d997d364a 100644
--- a/pkgs/by-name/xc/xcat/package.nix
+++ b/pkgs/by-name/xc/xcat/package.nix
@@ -7,7 +7,6 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "xcat";
   version = "1.2.0";
-  disabled = python3.pythonOlder "3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
