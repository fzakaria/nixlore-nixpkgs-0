From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulum-group-chat: 1.15.0 -> 1.17.3
Date: Sun, 30 Aug 2026 09:08:41 +0000
Message-ID: <557942.patch.5410f77485e3@nixpkgs.nixlore.dev>
In-Reply-To: <557942@nixpkgs.nixlore.dev>
References: <557942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557942/commits/5410f77485e31f7e2f4cde7362df4adb5efdb9d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulum-group-chat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-group-chat/package.nix b/pkgs/by-name/re/reticulum-group-chat/package.nix
index eb5ccd9d61d4..ce906212c86c 100644
--- a/pkgs/by-name/re/reticulum-group-chat/package.nix
+++ b/pkgs/by-name/re/reticulum-group-chat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-group-chat";
-  version = "1.15.0";
+  version = "1.17.3";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "thatSFguy";
     repo = "reticulum-group-chat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Oc7QidFYgeE3YDH0y6mSfEfCkIx/uzxauqO47s/IU0I=";
+    hash = "sha256-meCdO9k/Z49UXhvARBAqh0xmAdGAC8rYbKryr32ggqs=";
   };
 
-  vendorHash = "sha256-qMmEi7OYv2xzYOoeBWQ0omeIrcTyhxylw2qvv9kd9dk=";
+  vendorHash = "sha256-g8kryzKJWURvO6PT3Eff/usAbjtnQ0Q6SeX8IktXcb4=";
 
   ldflags = [ "-s" ];
 
