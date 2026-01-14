From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] python3Packages.python-socks: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:13:00 +0000
Message-ID: <479910.patch.2e7ee782c13a@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/2e7ee782c13a92dd905d765507292222c2188922
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-socks/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
index 022aca1ca197..3e844a037dc9 100644
--- a/pkgs/development/python-modules/python-socks/default.nix
+++ b/pkgs/development/python-modules/python-socks/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "2.7.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6.2";
-
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
