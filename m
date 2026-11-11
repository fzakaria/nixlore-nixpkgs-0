From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-eco: 0.1.8 -> 0.4.0
Date: Wed, 11 Nov 2026 05:51:06 +0000
Message-ID: <586572.patch.89ed2c478801@nixpkgs.nixlore.dev>
In-Reply-To: <586572@nixpkgs.nixlore.dev>
References: <586572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586572/commits/89ed2c478801164ec9089f4fab7f7a7902ecaa8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-eco/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-eco/package.nix b/pkgs/by-name/gh/gh-eco/package.nix
index 64ea6e614252..316d1972708a 100644
--- a/pkgs/by-name/gh/gh-eco/package.nix
+++ b/pkgs/by-name/gh/gh-eco/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
 }:
 let
-  version = "0.1.8";
+  version = "0.4.0";
 in
 buildGoModule {
   pname = "gh-eco";
@@ -14,10 +14,10 @@ buildGoModule {
     owner = "jrnxf";
     repo = "gh-eco";
     tag = "v${version}";
-    hash = "sha256-DFidh2IWT5pvrsxp1sm59KB+Xunm6KhdYoMGJsM0gQw=";
+    hash = "sha256-kTHLhrsTzTi9eEi0S3q/kEmqaQPQHpR3OcKQWTOjFYY=";
   };
 
-  vendorHash = "sha256-WuAV6g/UVaCexRzWxNuJwFntQA0Vexp8D/Z+DcNLbZE=";
+  vendorHash = "sha256-HwUAeAq6gi9PWnx2Y60K2U8vwFesJbgaDRaICGaScPc=";
 
   ldflags = [
     "-s"
