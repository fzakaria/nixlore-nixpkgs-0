From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] usbrip: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:52 +0000
Message-ID: <479910.patch.e425bc40c724@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/e425bc40c724efc62d03698eb44985c3f10b615e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbrip/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/us/usbrip/package.nix b/pkgs/by-name/us/usbrip/package.nix
index 9ec88c6d4cad..11e25d1053b6 100644
--- a/pkgs/by-name/us/usbrip/package.nix
+++ b/pkgs/by-name/us/usbrip/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication {
   version = "0-unstable-2021-07-02";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "snovvcrash";
     repo = "usbrip";
