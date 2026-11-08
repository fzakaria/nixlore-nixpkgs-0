From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seanime: 3.10.2 -> 3.10.4
Date: Sun, 08 Nov 2026 08:58:43 +0000
Message-ID: <584872.patch.440000bd9544@nixpkgs.nixlore.dev>
In-Reply-To: <584872@nixpkgs.nixlore.dev>
References: <584872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584872/commits/440000bd9544e9495d4cd421c329066600d61f3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seanime/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
index 6d7ebd339fa7..11a8f9f1a82a 100644
--- a/pkgs/by-name/se/seanime/package.nix
+++ b/pkgs/by-name/se/seanime/package.nix
@@ -11,13 +11,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "seanime";
-  version = "3.10.2";
+  version = "3.10.4";
 
   src = fetchFromGitHub {
     owner = "5rahim";
     repo = "seanime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YLpMsvOOqr1wrdE3buqR0DP1GFhMvIkp9+WhpfGTgTk=";
+    hash = "sha256-3vJ3gtXa5RBpHCQikY+YEmyKRjThyzPyjTHuzOuUaS4=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     npmRoot = "seanime-web";
     npmDeps = fetchNpmDeps {
       src = "${finalAttrs.src}/seanime-web";
-      hash = "sha256-ddXxGWSHubOcMppXJTLYnF9ZCYTRhf1ffZM0Wak5O8c=";
+      hash = "sha256-fVZQADT1owzzqUjjamD8lzmEjLAJqYPatLOYvuBzSQQ=";
     };
   };
 
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
     rm -rf .github
   '';
 
-  vendorHash = "sha256-eTKLiwyB3bUIUlwLck8NG6oRdYaJioNs4AiSSPjADyg=";
+  vendorHash = "sha256-dCFDttoAqhXEErRtOS5Ti3CxyionxQQTglnOmsVRMto=";
 
   subPackages = [ "." ];
 
