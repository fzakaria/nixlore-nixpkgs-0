From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] pylode: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:50 +0000
Message-ID: <479910.patch.a8d8d927bcad@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/a8d8d927bcadd1ea8436ae7e7498676b42eb74ca
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pylode/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/py/pylode/package.nix b/pkgs/by-name/py/pylode/package.nix
index 7356f3b5b987..099007f6a661 100644
--- a/pkgs/by-name/py/pylode/package.nix
+++ b/pkgs/by-name/py/pylode/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication rec {
   version = "2.13.3";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "RDFLib";
     repo = "pylode";
