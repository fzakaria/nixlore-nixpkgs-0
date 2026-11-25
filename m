From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setconf: 0.7.7 -> 0.7.8
Date: Wed, 25 Nov 2026 07:02:37 +0000
Message-ID: <592864.patch.7c358b9d1513@nixpkgs.nixlore.dev>
In-Reply-To: <592864@nixpkgs.nixlore.dev>
References: <592864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592864/commits/7c358b9d1513e8feef98e700e3430e46c4ff142d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setconf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/setconf/package.nix b/pkgs/by-name/se/setconf/package.nix
index 275adf7f4b41..7260fe456991 100644
--- a/pkgs/by-name/se/setconf/package.nix
+++ b/pkgs/by-name/se/setconf/package.nix
@@ -7,13 +7,13 @@
 let
   self = python3Packages.buildPythonApplication {
     pname = "setconf";
-    version = "0.7.7";
+    version = "0.7.8";
 
     src = fetchFromGitHub {
       owner = "xyproto";
       repo = "setconf";
       rev = self.version;
-      hash = "sha256-HYZdDtDlGrT3zssDdMW3559hhC+cPy8qkmM8d9zEa1A=";
+      hash = "sha256-ZyqtMGHd3AbpirWkHhMiPKLVr3H6Fw2IVPuImWbuW3U=";
     };
 
     build-system = with python3Packages; [ setuptools ];
