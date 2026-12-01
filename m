From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbrr: 0.4.1 -> 0.4.2
Date: Tue, 01 Dec 2026 03:32:01 +0000
Message-ID: <595928.patch.a66a93c4dac0@nixpkgs.nixlore.dev>
In-Reply-To: <595928@nixpkgs.nixlore.dev>
References: <595928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595928/commits/a66a93c4dac06e8ae78c6f46822a004616a3e83c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upbrr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
index d44abb2a2a5c..0049b4c4ae5c 100644
--- a/pkgs/by-name/up/upbrr/package.nix
+++ b/pkgs/by-name/up/upbrr/package.nix
@@ -18,18 +18,18 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "upbrr";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "upbrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H7+5s5OwpbGuUOTSKOStTigBsqCvn5FNaFWKNwcNOaQ=";
+    hash = "sha256-1HmR6blnmPH8zMu/dqLSFW3ZFbAtWCL4dLPTYijn2yE=";
   };
 
   __structuredAttrs = true;
 
-  vendorHash = "sha256-p12mIRlZiDPheJLcMJIo0D6x0SWF1ctogfo8D+2cQp4=";
+  vendorHash = "sha256-n30ydGJze/gB6+Em7gtGneKxNorRdPnk87ICqg+Hx/o=";
 
   subPackages = [ "cmd/upbrr" ];
 
@@ -81,7 +81,7 @@ buildGo127Module (finalAttrs: {
           sourceRoot
           ;
         fetcherVersion = 4;
-        hash = "sha256-3uIqj2XeLdI96hXnEZIhtlLCeQVigfXE13iC0mfe4f4=";
+        hash = "sha256-qg037caGM7oav40r14tNTPic8lqJy09RBkR51DUjj/c=";
       };
 
       pnpmBuildScript = "build:bundle";
