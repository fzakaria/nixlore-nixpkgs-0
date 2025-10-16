From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakapi: 2.15.0 -> 2.16.0
Date: Thu, 16 Oct 2025 11:09:03 +0000
Message-ID: <452555.patch.7bb62885a162@nixpkgs.nixlore.dev>
In-Reply-To: <452555@nixpkgs.nixlore.dev>
References: <452555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452555/commits/7bb62885a1627d09d240fa24ca03a2a40cfa41d8
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/muety/wakapi/releases/tag/2.16.0
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/wa/wakapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index aa9e12607053..33c0d9bf452f 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "2.15.0";
+  version = "2.16.0";
 in
 buildGoLatestModule {
   pname = "wakapi";
@@ -16,10 +16,10 @@ buildGoLatestModule {
     owner = "muety";
     repo = "wakapi";
     tag = version;
-    hash = "sha256-tRLZV8vZEvPq5hsUhj5h3AtSGvYXm1SXc+w3CRZFIRU=";
+    hash = "sha256-g8Ytyys0gh3AnZMk4GYREgUNGpvwU3U+0qCbtwZldMI=";
   };
 
-  vendorHash = "sha256-912x6LwitYXdjWpP75Xoc56JXadeLQZuESSyLoaJcU0=";
+  vendorHash = "sha256-MVIzx3s0mm7VqP4xT3KF8GfLEUrp+tN+EYhHJl89uEM=";
 
   # Not a go module required by the project, contains development utilities
   excludedPackages = [ "scripts" ];
