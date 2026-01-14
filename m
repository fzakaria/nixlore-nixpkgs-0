From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] brutalmaze: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:35 +0000
Message-ID: <479981.patch.86ea89c1afe3@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/86ea89c1afe3c08c148fc9beaee5358c89503529
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutalmaze/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index 6c246383e93f..93982705deb1 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -8,7 +8,6 @@ python312Packages.buildPythonApplication rec {
   pname = "brutalmaze";
   version = "1.1.1";
   pyproject = true;
-  disabled = python312Packages.pythonOlder "3.7";
 
   src = fetchFromSourcehut {
     owner = "~cnx";
