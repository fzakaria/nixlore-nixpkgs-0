From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2026.10.1 -> 2026.11.3
Date: Fri, 04 Dec 2026 23:37:45 +0000
Message-ID: <597719.patch.f9b9c7213d7e@nixpkgs.nixlore.dev>
In-Reply-To: <597719@nixpkgs.nixlore.dev>
References: <597719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597719/commits/f9b9c7213d7eaf899c72b9e661f7efd4e2228cea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index db0d8e706afc..11d030db5542 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -17,7 +17,7 @@ assert lib.assertMsg (
 
 let
   pname = "burpsuite";
-  version = "2026.10.1";
+  version = "2026.11.3";
 
   src = fetchurl {
     name = "burpsuite.jar";
@@ -26,7 +26,7 @@ let
       "https://portswigger.net/burp/releases/download?product=desktop&version=${version}&type=Jar"
       "https://web.archive.org/web/https://portswigger.net/burp/releases/download?product=desktop&version=${version}&type=Jar"
     ];
-    hash = "sha256-6KsIZTexZDuRygnS/CpsPgiouuDIUoB5fFyex2UGw8U=";
+    hash = "sha256-IoTXM3vA0/EYkJQZdyCvaKAT2qtknALaR2VZrywcrsI=";
   };
 
   description = "Integrated platform for performing security testing of web applications";
