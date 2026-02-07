From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shot-scraper: 1.9 -> 1.9.1
Date: Sat, 07 Feb 2026 20:52:58 +0000
Message-ID: <488089.patch.6b2ce71060df@nixpkgs.nixlore.dev>
In-Reply-To: <488089@nixpkgs.nixlore.dev>
References: <488089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488089/commits/6b2ce71060df376d599347d49605d53b5768bed0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shot-scraper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shot-scraper/package.nix b/pkgs/by-name/sh/shot-scraper/package.nix
index d8be38b4bca6..61ab9494d0a5 100644
--- a/pkgs/by-name/sh/shot-scraper/package.nix
+++ b/pkgs/by-name/sh/shot-scraper/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "shot-scraper";
-  version = "1.9";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "shot-scraper";
     tag = finalAttrs.version;
-    hash = "sha256-HIiUZZz2/EqTdaCtiaqVaJfbRwkoYL8H6XHaIYP0R6M=";
+    hash = "sha256-l1SPhdcQ2lH2Glw4BJSlJxUSBE28b5/ny+66hUJtOQU=";
   };
 
   postPatch = ''
