From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwjs: 0.119.0 -> 0.119.2
Date: Mon, 02 Nov 2026 18:39:00 +0000
Message-ID: <582348.patch.07e54cc58f7c@nixpkgs.nixlore.dev>
In-Reply-To: <582348@nixpkgs.nixlore.dev>
References: <582348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582348/commits/07e54cc58f7ca41a1a7c8379ddd71518967a7f6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index 4006bac6275c..228a9624bfcf 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -114,7 +114,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nwjs";
-  version = "0.119.0";
+  version = "0.119.2";
 
   src =
     let
@@ -183,19 +183,19 @@ stdenv.mkDerivation (finalAttrs: {
       {
         normal-arm64 = fetchurl {
           url = mkUrl "normal" "arm64";
-          hash = "sha256-h/fvo2OcptCLcC3uQOZqW9N7EtVqQ/90HvVlHsFDBpA=";
+          hash = "sha256-iS8aOXOdHoPvBCmXq8ZQbgjvjv5ThDGFBY5x0YZTWws=";
         };
         normal-x64 = fetchurl {
           url = mkUrl "normal" "x64";
-          hash = "sha256-WXL8p2jEYDyL406iebK/LckkgcwGkwtBVf0R5oXqafo=";
+          hash = "sha256-6xy2Xz38SZZtjJqD2hquPC5OkWqq5tYjpjSmhg0pIk4=";
         };
         sdk-arm64 = fetchurl {
           url = mkUrl "sdk" "arm64";
-          hash = "sha256-4dUEGO5scBB1V9WU4fWCZbT4pAStQcFJdKE0kkEKkCM=";
+          hash = "sha256-YqmkyrEaUrTJp3A+ygtYP0YP+XYY2D5ytMX2nrCLd/Y=";
         };
         sdk-x64 = fetchurl {
           url = mkUrl "sdk" "x64";
-          hash = "sha256-/CnSNfg3XqGIiVoRbxIuNAFXAejPkbaB9kjq1NTGXFI=";
+          hash = "sha256-D20Y4AnUyWXAYZz8OgpqAXI0WB9wv2XCxUfzMLBwjNI=";
         };
       };
 
