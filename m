From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dux-shell: 2.1.0 -> 2.1.1
Date: Fri, 06 Nov 2026 17:22:07 +0000
Message-ID: <584096.patch.38cb629b51d9@nixpkgs.nixlore.dev>
In-Reply-To: <584096@nixpkgs.nixlore.dev>
References: <584096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584096/commits/38cb629b51d9b478f26beea1afc1a2b60ece06f2
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
index 2e3f2c1dbd04..467ee94889cd 100644
--- a/pkgs/by-name/du/dux-shell/package.nix
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -29,7 +29,7 @@ buildGoLatestModule (
   in
   {
     pname = "dux-shell";
-    version = "2.1.0";
+    version = "2.1.1";
 
     __structuredAttrs = true;
 
@@ -38,12 +38,12 @@ buildGoLatestModule (
       repo = "dux-shell";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-Qp3Md/8UWjzUdC78IbgwKABY+1F2sOGmzWwavWEVS3o=";
+      hash = "sha256-up4L+ETx/igTj8c6gPGkSBr9W602/ck2DUNGNqaIQB8=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
 
-    vendorHash = "sha256-TZVq/BHFu6brw8MMdGDZWUiZUxtjNjKRKxR8SSV7W50=";
+    vendorHash = "sha256-VP9hmrJwlnjISkLGPjn5Qd7DTbnZrv0KqlgclzXE1Bw=";
 
     tags = [ "withshell" ];
 
