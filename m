From: "megapixel-code" <chainemegapixel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangowc: 0.12.8 -> 0.13.1
Date: Mon, 18 May 2026 11:19:24 +0000
Message-ID: <521541.patch.62d0d09442bb@nixpkgs.nixlore.dev>
In-Reply-To: <521541@nixpkgs.nixlore.dev>
References: <521541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521541/commits/62d0d09442bbf2391cb33bd25ad98c1942c4b4f5
X-GitHub-Login: megapixel-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mangowm/mango/releases/tag/0.13.1
---
 pkgs/by-name/ma/mangowc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
index 73d105379d7a..5b778bd69702 100644
--- a/pkgs/by-name/ma/mangowc/package.nix
+++ b/pkgs/by-name/ma/mangowc/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangowc";
-  version = "0.12.8";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-k9qFn9I+eeAq1kBfw6QRLRMDb6sIV+pgd5zpKNoc1ck=";
+    hash = "sha256-HohogY2Ec/JyACrQzGtG2GL7D4K5b0Mg5gBBlJXW/2s=";
   };
 
   nativeBuildInputs = [
