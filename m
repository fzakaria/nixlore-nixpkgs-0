From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/43] tg: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:50 +0000
Message-ID: <481332.patch.3db930841b37@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/3db930841b374d4ae336774126af8df96e1577a1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tg/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tg/tg/package.nix b/pkgs/by-name/tg/tg/package.nix
index ad714cd23cd1..6f37fa8ac62d 100644
--- a/pkgs/by-name/tg/tg/package.nix
+++ b/pkgs/by-name/tg/tg/package.nix
@@ -10,7 +10,6 @@ python3Packages.buildPythonApplication rec {
   pname = "tg";
   version = "0.22.0";
   pyproject = true;
-  disabled = python3Packages.pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "paul-nameless";
