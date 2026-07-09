From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2026-06-07 -> 0-unstable-2026-06-17
Date: Thu, 09 Jul 2026 04:50:49 +0000
Message-ID: <539823.patch.70ca400558c9@nixpkgs.nixlore.dev>
In-Reply-To: <539823@nixpkgs.nixlore.dev>
References: <539823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539823/commits/70ca400558c98917cdffdebf8903c2f91b488930
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2bb41072a353e199fd97fdb372cf86b5a1c60fc5)
---
 pkgs/by-name/ty/typescript-go/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 451d1adafe25..6021101f6a9d 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -15,17 +15,17 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2026-06-07";
+  version = "0-unstable-2026-06-17";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "254e9a5331fe7e08a8303deecc45521f98e1e5f9";
-    hash = "sha256-a6G86TTxxjWWB3pVM1B5EdRcpwaFQW5RKoi+wWizMdY=";
+    rev = "2fb5d4ce13935aef1f3c2896fad76d0ab4d43604";
+    hash = "sha256-PkMX++B5qsHAib/VHc8QS0WAo9d/jXatlF6sUPymBN4=";
     fetchSubmodules = false;
   };
 
-  vendorHash = "sha256-9eu1850py6hn0m93ofJ3k7cjFcSaVxpaUStzAE/EtgA=";
+  vendorHash = "sha256-EDaok/vDi7r9L3HGiUN8+Xg39cACihHxBn3BQayDs2M=";
 
   ldflags = [
     "-s"
