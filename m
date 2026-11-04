From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] reticulum-group-chat: 1.17.3 -> 1.18.1
Date: Wed, 04 Nov 2026 10:08:19 +0000
Message-ID: <583126.patch.1eb4123b9ca0@nixpkgs.nixlore.dev>
In-Reply-To: <583126@nixpkgs.nixlore.dev>
References: <583126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583126/commits/1eb4123b9ca08d2ab164f51c996c036003ae7e71
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulum-group-chat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-group-chat/package.nix b/pkgs/by-name/re/reticulum-group-chat/package.nix
index ce906212c86c..808e639a70a9 100644
--- a/pkgs/by-name/re/reticulum-group-chat/package.nix
+++ b/pkgs/by-name/re/reticulum-group-chat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-group-chat";
-  version = "1.17.3";
+  version = "1.18.1";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "thatSFguy";
     repo = "reticulum-group-chat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-meCdO9k/Z49UXhvARBAqh0xmAdGAC8rYbKryr32ggqs=";
+    hash = "sha256-dORdsrLYrWyJvgMDhuv9IBgJr2rCSEQuYIKFxDAHE1Y=";
   };
 
-  vendorHash = "sha256-g8kryzKJWURvO6PT3Eff/usAbjtnQ0Q6SeX8IktXcb4=";
+  vendorHash = "sha256-c/UUeg1bZRGFm2HLB3s/yzvfe7mg8w+WpBjLdvTvCmw=";
 
   ldflags = [ "-s" ];
 
