From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] shot-scraper: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:51 +0000
Message-ID: <479910.patch.be1cc6c3015c@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/be1cc6c3015cde9dacc7e156a516f88c89e86bb5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shot-scraper/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sh/shot-scraper/package.nix b/pkgs/by-name/sh/shot-scraper/package.nix
index 5052334b68ed..4818f015a263 100644
--- a/pkgs/by-name/sh/shot-scraper/package.nix
+++ b/pkgs/by-name/sh/shot-scraper/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication rec {
   version = "1.8";
   pyproject = true;
 
-  disabled = python3.pkgs.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "shot-scraper";
