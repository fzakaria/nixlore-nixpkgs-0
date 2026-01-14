From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] xxh: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:53 +0000
Message-ID: <479910.patch.4f7943758323@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/4f7943758323b7f5dadf253ca6ca1002f5431722
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxh/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xx/xxh/package.nix b/pkgs/by-name/xx/xxh/package.nix
index e9a9b4da45c1..70e6e5b5e098 100644
--- a/pkgs/by-name/xx/xxh/package.nix
+++ b/pkgs/by-name/xx/xxh/package.nix
@@ -9,7 +9,6 @@ python3.pkgs.buildPythonApplication rec {
   pname = "xxh";
   version = "0.8.14";
   pyproject = true;
-  disabled = python3.pkgs.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "xxh";
