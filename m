From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/65] legendary-gl: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:08 +0000
Message-ID: <481065.patch.6213c60987a1@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/6213c60987a1c871ceb06d1b7ebad9873025bf8d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legendary-gl/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/le/legendary-gl/package.nix b/pkgs/by-name/le/legendary-gl/package.nix
index cf0c0dc8bb79..0f46e05b024f 100644
--- a/pkgs/by-name/le/legendary-gl/package.nix
+++ b/pkgs/by-name/le/legendary-gl/package.nix
@@ -26,8 +26,6 @@ python3Packages.buildPythonApplication {
     filelock
   ];
 
-  disabled = python3Packages.pythonOlder "3.8";
-
   # no tests
   doCheck = false;
 
