From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] offpunk: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:39 +0000
Message-ID: <479981.patch.52f1281fdd53@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/52f1281fdd53fface9045d9b60730c02753e4163
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offpunk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index 462acbcc275e..01c0431ee483 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -17,8 +17,6 @@ python3Packages.buildPythonApplication rec {
   version = "2.8";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.7";
-
   src = fetchFromSourcehut {
     owner = "~lioploum";
     repo = "offpunk";
