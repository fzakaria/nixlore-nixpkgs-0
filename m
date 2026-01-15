From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.vld: 0.19.0 -> 0.19.1
Date: Thu, 15 Jan 2026 08:24:31 +0000
Message-ID: <480287.patch.357e3d10ad35@nixpkgs.nixlore.dev>
In-Reply-To: <480287@nixpkgs.nixlore.dev>
References: <480287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480287/commits/357e3d10ad35c05fb4c1d5704476e2a65c1d6779
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/vld/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
index e995e4033df2..5b120f95f2aa 100644
--- a/pkgs/development/php-packages/vld/default.nix
+++ b/pkgs/development/php-packages/vld/default.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "0.19.0";
+  version = "0.19.1";
 in
 buildPecl {
   pname = "vld";
@@ -17,7 +17,7 @@ buildPecl {
     owner = "derickr";
     repo = "vld";
     tag = version;
-    hash = "sha256-pQ1KIdGtV7bN5nROOJHR7C1eFMqVioTNLPAsJzH86NI=";
+    hash = "sha256-fNmDH5jUwwYYgIpDSvb+NVcg+q97QzKCcx1uaMBwDrs=";
   };
 
   # Tests relies on PHP 7.0
