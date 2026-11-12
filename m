From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klog-time-tracker: 7.1 -> 7.2
Date: Thu, 12 Nov 2026 23:59:00 +0000
Message-ID: <587432.patch.b3ed1222ef57@nixpkgs.nixlore.dev>
In-Reply-To: <587432@nixpkgs.nixlore.dev>
References: <587432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587432/commits/b3ed1222ef572c123e5dae67112289c16fad4aa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klog-time-tracker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/klog-time-tracker/package.nix b/pkgs/by-name/kl/klog-time-tracker/package.nix
index 8767a3169a78..f481174d1b72 100644
--- a/pkgs/by-name/kl/klog-time-tracker/package.nix
+++ b/pkgs/by-name/kl/klog-time-tracker/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "klog-time-tracker";
-  version = "7.1";
+  version = "7.2";
 
   src = fetchFromGitHub {
     owner = "jotaen";
     repo = "klog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqHtxaArJ+gStZwZ/bE/luJa7JphbrNgAES0nTKFYTE=";
+    hash = "sha256-qRbANEJLmJplus0Pr7SGQY7cRVxHL5p3B89b0n9LoWE=";
   };
 
-  vendorHash = "sha256-TyUGsJNWNEMPGg35oXorNFQ1Hjy9u3qRUVYXeabKDAM=";
+  vendorHash = "sha256-NLlFBupa7Uy2sjIu/RZ3By2IxnekSRIMjJvGBFJB3Xs=";
 
   meta = {
     description = "Command line tool for time tracking in a human-readable, plain-text file format";
