From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages.stdpp : 1.11.0 -> 1.12.0
Date: Wed, 23 Jul 2025 10:32:53 +0000
Message-ID: <427709.patch.0ae572c8acd2@nixpkgs.nixlore.dev>
In-Reply-To: <427709@nixpkgs.nixlore.dev>
References: <427709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427709/commits/0ae572c8acd2345b9f92ce995508204deda98727
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/stdpp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/stdpp/default.nix b/pkgs/development/coq-modules/stdpp/default.nix
index ae198228f8b3..10dce5b13c29 100644
--- a/pkgs/development/coq-modules/stdpp/default.nix
+++ b/pkgs/development/coq-modules/stdpp/default.nix
@@ -17,7 +17,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.19" "9.1") "1.11.0")
+      (case (range "8.19" "9.1") "1.12.0")
       (case (range "8.18" "8.19") "1.10.0")
       (case (range "8.16" "8.18") "1.9.0")
       (case (range "8.13" "8.17") "1.8.0")
@@ -25,6 +25,7 @@ mkCoqDerivation {
       (case (range "8.11" "8.13") "1.5.0")
       (case (range "8.8" "8.10") "1.4.0")
     ] null;
+  release."1.12.0".sha256 = "sha256-2o8YMkKbXrKHwtfpkdAovxl+2NZZk958GjSSd9wcEIU=";
   release."1.11.0".sha256 = "sha256-yqnkaA5gUdZBJZ3JnvPYh11vKQRl0BAnior1yGowG7k=";
   release."1.10.0".sha256 = "sha256-bfynevIKxAltvt76lsqVxBmifFkzEhyX8lRgTKxr21I=";
   release."1.9.0".sha256 = "sha256-OXeB+XhdyzWMp5Karsz8obp0rTeMKrtG7fu/tmc9aeI=";
