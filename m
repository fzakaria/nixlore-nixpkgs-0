From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbrr: 0.4.0 -> 0.4.1
Date: Tue, 27 Oct 2026 18:25:51 +0000
Message-ID: <579746.patch.ee00d6fc1bc2@nixpkgs.nixlore.dev>
In-Reply-To: <579746@nixpkgs.nixlore.dev>
References: <579746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579746/commits/ee00d6fc1bc2d413d971bddcd33ad71e5c257e7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upbrr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
index 74fbe5089180..d44abb2a2a5c 100644
--- a/pkgs/by-name/up/upbrr/package.nix
+++ b/pkgs/by-name/up/upbrr/package.nix
@@ -18,18 +18,18 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "upbrr";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "upbrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BouCKS4sz4Immx6OM7XackRcYJWSlSUwv7dSdZ6jo8s=";
+    hash = "sha256-H7+5s5OwpbGuUOTSKOStTigBsqCvn5FNaFWKNwcNOaQ=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-B0+552arHY1tGKU3U0S41/fmWekHQRHRyO6dKppc6jk=";
+  vendorHash = "sha256-p12mIRlZiDPheJLcMJIo0D6x0SWF1ctogfo8D+2cQp4=";
 
   subPackages = [ "cmd/upbrr" ];
 
@@ -81,7 +81,7 @@ buildGo127Module (finalAttrs: {
           sourceRoot
           ;
         fetcherVersion = 4;
-        hash = "sha256-0KQ5TmPTmVvvqsiVm/rhT6i7v/Dd+JzWU0uhVGQwKhk=";
+        hash = "sha256-3uIqj2XeLdI96hXnEZIhtlLCeQVigfXE13iC0mfe4f4=";
       };
 
       pnpmBuildScript = "build:bundle";
