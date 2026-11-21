From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddns-go: 6.17.8 -> 6.18.0
Date: Sat, 21 Nov 2026 15:17:32 +0000
Message-ID: <591357.patch.01efb9007e47@nixpkgs.nixlore.dev>
In-Reply-To: <591357@nixpkgs.nixlore.dev>
References: <591357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591357/commits/01efb9007e47804eb92279bf4a75c01c26519096
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddns-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dd/ddns-go/package.nix b/pkgs/by-name/dd/ddns-go/package.nix
index 67fc2154a361..6271cb06bd9e 100644
--- a/pkgs/by-name/dd/ddns-go/package.nix
+++ b/pkgs/by-name/dd/ddns-go/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ddns-go";
-  version = "6.17.8";
+  version = "6.18.0";
 
   src = fetchFromGitHub {
     owner = "jeessy2";
     repo = "ddns-go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-28//o+z7qnbmyxoCSV68LjyTHJP3wt2shTOC3vjfKW8=";
+    hash = "sha256-vLhvQbgntH0pQLuvhVeoHTUP5FKq0wDOlnMhTcD5OFY=";
   };
 
-  vendorHash = "sha256-BFPWDBGBvWWm7wHwrRNxl4agYcvlzVGD+BNsYJ5fi84=";
+  vendorHash = "sha256-FBEby1Tcdhb0BkHKiy9CCQwmTIisKSS2ykrHz0PpvkM=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
