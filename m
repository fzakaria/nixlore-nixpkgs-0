From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/65] python3Packages.cli-ui: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:31 +0000
Message-ID: <481065.patch.029e4718f2a0@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/029e4718f2a01de9bf974665871046f3fb4f1edc
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cli-ui/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/cli-ui/default.nix b/pkgs/development/python-modules/cli-ui/default.nix
index 5a0cafd7a7c9..1637d78749ee 100644
--- a/pkgs/development/python-modules/cli-ui/default.nix
+++ b/pkgs/development/python-modules/cli-ui/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   poetry-core,
   colorama,
   tabulate,
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.19.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8.1";
-
   src = fetchFromGitHub {
     owner = "your-tools";
     repo = "python-cli-ui";
