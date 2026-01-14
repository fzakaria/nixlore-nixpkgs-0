From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] alerta: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 02:12:47 +0000
Message-ID: <479910.patch.c4a789f33722@nixpkgs.nixlore.dev>
In-Reply-To: <479910@nixpkgs.nixlore.dev>
References: <479910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479910/commits/c4a789f33722e3d3830d1120b4f699bb1191c4bf
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alerta/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/al/alerta/package.nix b/pkgs/by-name/al/alerta/package.nix
index 5211f0bb37fe..aa6d71e48641 100644
--- a/pkgs/by-name/al/alerta/package.nix
+++ b/pkgs/by-name/al/alerta/package.nix
@@ -25,8 +25,6 @@ python3.pkgs.buildPythonApplication rec {
 
   doCheck = false;
 
-  disabled = python3.pythonOlder "3.6";
-
   meta = {
     homepage = "https://alerta.io";
     description = "Alerta Monitoring System command-line interface";
