From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octo-sts: 0.12.0 -> 0.14.4
Date: Thu, 26 Nov 2026 18:39:50 +0000
Message-ID: <593757.patch.2e0501da88c4@nixpkgs.nixlore.dev>
In-Reply-To: <593757@nixpkgs.nixlore.dev>
References: <593757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593757/commits/2e0501da88c40dc875b5f129725a7bf572a6712e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a23ed0a39d3771539a0a7295a843daeeff875b6)
---
 pkgs/by-name/oc/octo-sts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/octo-sts/package.nix b/pkgs/by-name/oc/octo-sts/package.nix
index 44a546462366..c6a071d31e65 100644
--- a/pkgs/by-name/oc/octo-sts/package.nix
+++ b/pkgs/by-name/oc/octo-sts/package.nix
@@ -6,7 +6,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "octo-sts";
-  version = "0.12.0";
+  version = "0.14.4";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGo127Module (finalAttrs: {
     owner = "octo-sts";
     repo = "app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qYLOxZ6hwsI59Brhfajhb2UOpzv4AG9v+gDxLRDrxNA=";
+    hash = "sha256-B3hd/mP8fxOSyltrh4ySn16rEkiUjJ2ZpTDxETMjrjY=";
   };
 
-  vendorHash = "sha256-RQe4gC77C3pZvV9/YeiXIVYAq9SFbLay6mwqK6BudzM=";
+  vendorHash = "sha256-eHGQwnshnC8YGcGtpLMwyTBlM/t/YD82mE/Bmp2oB/g=";
 
   # Upstream publishes container images for these two components.
   subPackages = [
