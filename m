From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rom: 0.5.0 -> 0.6.1
Date: Wed, 18 Nov 2026 13:37:17 +0000
Message-ID: <589922.patch.be8be6a46cf7@nixpkgs.nixlore.dev>
In-Reply-To: <589922@nixpkgs.nixlore.dev>
References: <589922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589922/commits/be8be6a46cf750fcae04865ca7e5dc4ce35c8e1a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
index 56e57f7e4688..3642f5182af5 100644
--- a/pkgs/by-name/ro/rom/package.nix
+++ b/pkgs/by-name/ro/rom/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rom";
-  version = "0.5.0";
+  version = "0.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "manic-systems";
     repo = "rom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UQMxdZKSqb6EyYCIIre2xPnR+leWf8lmtiMT915PJbc=";
+    hash = "sha256-KRYqHqIOlfcpkxDTQJT7FDlmNpucexRlgWF24AvajuI=";
   };
 
-  cargoHash = "sha256-eO568DgN0zfFpX+B/DjlFBfmIDRrkHlZgnRn30ka7T8=";
+  cargoHash = "sha256-XcFgDZQQGY9HMGEf6K8RSEOS5bRcjo4wdWIrlbMOhtw=";
 
   passthru.updateScript = nix-update-script { };
 
