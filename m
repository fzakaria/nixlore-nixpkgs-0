From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] autobrr: 1.91.1 -> 1.92.0
Date: Thu, 05 Feb 2026 16:52:43 +0000
Message-ID: <487343.patch.0613d6962399@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/0613d6962399262ae2af32e8b345c0d3768b5c29
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index 4f373e136d10..d6ffcc1f92e7 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -18,16 +18,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "autobrr";
-  version = "1.91.1";
+  version = "1.92.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "autobrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L5fo77TFnanhIgTQQDQH27W88lIoanj1b6lL/7k+U5o=";
+    hash = "sha256-bGSYI2l1+Vu8A9/QlDYyvfmJNUCgKPRc0K9v+OlNAkc=";
   };
 
-  vendorHash = "sha256-tHcO0+ZlXxZfqygsoDqORuYRyGsvvqQFNfRfmH23Gx4=";
+  vendorHash = "sha256-mLlO+6JQtiwBibqUxc9MsZ//LqQlRS2ICtPozr7JevY=";
 
   excludedPackages = [
     "cmd/autobrr-desktop"
@@ -80,7 +80,7 @@ buildGoModule (finalAttrs: {
           ;
         inherit pnpm;
         fetcherVersion = 5;
-        hash = "sha256-JYD+zmxx/kWijYjwHpjLeMgH/Lk61R/3xpgxVtjN+EI=";
+        hash = "sha256-0xD5qTGnGarCT4zWAvnAdmYGPCiuSjzwCflFFN7WDvc=";
       };
 
       installPhase = ''
