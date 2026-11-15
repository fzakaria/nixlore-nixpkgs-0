From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] nemo-preview: 6.6.0 -> 6.8.1
Date: Sun, 15 Nov 2026 05:49:19 +0000
Message-ID: <588480.patch.37080f861b1b@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/37080f861b1b8905149b8460f8aabe29168d0ebc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo-extensions/compare/6.6.0...6.8.1
---
 pkgs/by-name/ne/nemo-preview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-preview/package.nix b/pkgs/by-name/ne/nemo-preview/package.nix
index 1097e7deb513..8bdd70d41fdc 100644
--- a/pkgs/by-name/ne/nemo-preview/package.nix
+++ b/pkgs/by-name/ne/nemo-preview/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo-preview";
-  version = "6.6.0";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
     tag = finalAttrs.version;
-    hash = "sha256-tXeMkaCYnWzg+6ng8Tyg4Ms1aUeE3xiEkQ3tKEX6Vv8=";
+    hash = "sha256-IDhgOwO4gCC/Wfi++qac7XDFW1qFdHvhOIWXraGojWg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nemo-preview";
