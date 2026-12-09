From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] secretive: 4.0.0 -> 4.1.0
Date: Wed, 09 Dec 2026 16:43:28 +0000
Message-ID: <599916.patch.89d33a93bd12@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/89d33a93bd12bcdcc92680f955060ff110cda9a8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release brings P384 keys (used by default for new keys).

https://github.com/maxgoedjen/secretive/releases#release-v4.1.0
https://github.com/maxgoedjen/secretive/releases#release-v4.0.1
---
 pkgs/by-name/se/secretive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secretive/package.nix b/pkgs/by-name/se/secretive/package.nix
index 898127daf442..bd2f2d83dea2 100644
--- a/pkgs/by-name/se/secretive/package.nix
+++ b/pkgs/by-name/se/secretive/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "secretive";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchzip {
     url = "https://github.com/maxgoedjen/secretive/releases/download/v${finalAttrs.version}/Secretive.zip";
-    hash = "sha256-AP/ubwV9h/9EYj7J6psSUAkzBjee3QB3a4/7hv7nWYk=";
+    hash = "sha256-SSt0KKqCiyMJfBRaBTBfQKteoJiQoRus4B0u4AMoImk=";
     stripRoot = false;
   };
 
