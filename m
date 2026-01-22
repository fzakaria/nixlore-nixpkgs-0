From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swgp-go: 1.8.0-0-unstable-2026-01-18 -> 1.8.0-0-unstable-2026-01-24
Date: Thu, 22 Jan 2026 12:19:06 +0000
Message-ID: <482661.patch.e3f06638bdcd@nixpkgs.nixlore.dev>
In-Reply-To: <482661@nixpkgs.nixlore.dev>
References: <482661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482661/commits/e3f06638bdcd0ba96ee5f514cd77b826014ee320
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now supports proxyPSKFilePath in the config file.
---
 pkgs/by-name/sw/swgp-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swgp-go/package.nix b/pkgs/by-name/sw/swgp-go/package.nix
index 0163fe098498..99096eb601e9 100644
--- a/pkgs/by-name/sw/swgp-go/package.nix
+++ b/pkgs/by-name/sw/swgp-go/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule {
   pname = "swgp-go";
-  version = "1.8.0-0-unstable-2026-01-18";
+  version = "1.8.0-0-unstable-2026-01-24";
 
   src = fetchFromGitHub {
     owner = "database64128";
     repo = "swgp-go";
-    rev = "e8ed210b0a016c450ba371ee43041f2f53444841";
-    hash = "sha256-LDYNQwc6vdVkI0bqD96p64D25fz0aGclFDc8SqvCdJQ=";
+    rev = "12be9c3ac0ea2c39b167cde708192935f7263a76";
+    hash = "sha256-0W7yioZc86xfjrJKeCAPT4mLWyrQDaBa9QbGjrR/Tpc=";
   };
 
   vendorHash = "sha256-Ghv5FwSPQSUFQ1t2zWTXpFggCA4/qrQmnVYkYBF8AQ4=";
