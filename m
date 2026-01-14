From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] peru: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 01:46:59 +0000
Message-ID: <479906.patch.31bd1b9ef1a4@nixpkgs.nixlore.dev>
In-Reply-To: <479906@nixpkgs.nixlore.dev>
References: <479906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479906/commits/31bd1b9ef1a40207860c8d1a047ab93c8fa8ca84
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peru/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pe/peru/package.nix b/pkgs/by-name/pe/peru/package.nix
index 1fb1543b5e34..1c632f013ed9 100644
--- a/pkgs/by-name/pe/peru/package.nix
+++ b/pkgs/by-name/pe/peru/package.nix
@@ -9,8 +9,6 @@ python3Packages.buildPythonApplication rec {
   version = "1.3.4";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "buildinspace";
     repo = "peru";
