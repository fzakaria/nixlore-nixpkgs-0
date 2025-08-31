From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwjs-sdk: 0.100.1 -> 0.103.0
Date: Sun, 31 Aug 2025 01:29:54 +0000
Message-ID: <438775.patch.75128497c069@nixpkgs.nixlore.dev>
In-Reply-To: <438775@nixpkgs.nixlore.dev>
References: <438775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438775/commits/75128497c0690d70bd4a2defa04982f2fe5109fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nwjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 99a560c34ae0..7ef831d0c5f7 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -91,7 +91,7 @@ let
     ];
   };
 
-  version = "0.100.1";
+  version = "0.103.0";
 in
 stdenv.mkDerivation {
   pname = "nwjs";
@@ -106,7 +106,7 @@ stdenv.mkDerivation {
       hash =
         {
           "sdk-ia32" = "sha256-8T3lyQi5tvXhThapng/l+wEbmXdUQBqPT7HHDBpEk5Y=";
-          "sdk-x64" = "sha256-nD1MYEm+4sq4MHkiOI46IgM6oDWpcyVWl3Yis0beEIg=";
+          "sdk-x64" = "sha256-OK7wIHZqF6gagpmQJnHdp7sOGBd6bpiTobaZ+WtBP+M=";
           "ia32" = "sha256-TfAw7+z/I3eYRn20DN0sR9moqD23UG7nvQbeXQDNDcg=";
           "x64" = "sha256-EqLESL4zVdBzFvhPgXfcIwSVNNBVIMy1SdCu6eNU96Q=";
         }
