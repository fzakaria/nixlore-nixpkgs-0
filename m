From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colmap: 4.0.3 -> 4.0.4
Date: Mon, 27 Apr 2026 19:16:00 +0000
Message-ID: <514146.patch.c000d37230a7@nixpkgs.nixlore.dev>
In-Reply-To: <514146@nixpkgs.nixlore.dev>
References: <514146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514146/commits/c000d37230a711e05ab391c92009381c1b1209d7
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colmap/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index baf0b23fb91c..35b258738c98 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -100,14 +100,14 @@ let
     }
   ];
 in
-stdenv'.mkDerivation {
-  version = "4.0.3";
+stdenv'.mkDerivation rec {
+  version = "4.0.4";
   pname = "colmap";
   src = fetchFromGitHub {
     owner = "colmap";
     repo = "colmap";
-    rev = "e5b4a3e2276fe0cb81c3643d8ffdf124020c372e";
-    hash = "sha256-VV+ROjhrg7bEMV3QU6r4zCcMzC7tAPwTu6gV6/cmiH0=";
+    tag = version;
+    hash = "sha256-n9YwEqMSIh6vM2MVf7qxxVvDpsTLEsT37xoHiX66bL0=";
   };
 
   cmakeFlags = [
