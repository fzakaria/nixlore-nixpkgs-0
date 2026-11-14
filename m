From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwjs: 0.119.2 -> 0.120.0
Date: Sat, 14 Nov 2026 08:28:36 +0000
Message-ID: <588017.patch.42de49e052c7@nixpkgs.nixlore.dev>
In-Reply-To: <588017@nixpkgs.nixlore.dev>
References: <588017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588017/commits/42de49e052c79b0de0ff3ca3617e459d58053aed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index 228a9624bfcf..c28d5675fd77 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -114,7 +114,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nwjs";
-  version = "0.119.2";
+  version = "0.120.0";
 
   src =
     let
@@ -183,19 +183,19 @@ stdenv.mkDerivation (finalAttrs: {
       {
         normal-arm64 = fetchurl {
           url = mkUrl "normal" "arm64";
-          hash = "sha256-iS8aOXOdHoPvBCmXq8ZQbgjvjv5ThDGFBY5x0YZTWws=";
+          hash = "sha256-ItV8H4ARgevqMNJP/1c61X2K5JiryPfTRsxhcoTcjns=";
         };
         normal-x64 = fetchurl {
           url = mkUrl "normal" "x64";
-          hash = "sha256-6xy2Xz38SZZtjJqD2hquPC5OkWqq5tYjpjSmhg0pIk4=";
+          hash = "sha256-p1AsJInaVzHQIPMuD4zcT5a5IBLeU6og2gWtgquP2/U=";
         };
         sdk-arm64 = fetchurl {
           url = mkUrl "sdk" "arm64";
-          hash = "sha256-YqmkyrEaUrTJp3A+ygtYP0YP+XYY2D5ytMX2nrCLd/Y=";
+          hash = "sha256-hUsz4wkJaO76/18HwZVRmqPuIvSGdptGgXBjQdjKXkA=";
         };
         sdk-x64 = fetchurl {
           url = mkUrl "sdk" "x64";
-          hash = "sha256-D20Y4AnUyWXAYZz8OgpqAXI0WB9wv2XCxUfzMLBwjNI=";
+          hash = "sha256-l7rvsXldwXo7jkXrwDYXZ93VKqM5oBXGJ6Q4HWlF/p8=";
         };
       };
 
