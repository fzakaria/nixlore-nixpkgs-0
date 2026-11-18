From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipe: 2.4.9 -> 2.5.3
Date: Wed, 18 Nov 2026 22:21:14 +0000
Message-ID: <590108.patch.97270bc8ffd6@nixpkgs.nixlore.dev>
In-Reply-To: <590108@nixpkgs.nixlore.dev>
References: <590108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590108/commits/97270bc8ffd6fd06ee0df11a238ac3dcf8e3726c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steampipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
index 0cffbe1bc03c..dbaf771e7d43 100644
--- a/pkgs/by-name/st/steampipe/package.nix
+++ b/pkgs/by-name/st/steampipe/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "steampipe";
-  version = "2.4.9";
+  version = "2.5.3";
 
   env.CGO_ENABLED = 0;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "turbot";
     repo = "steampipe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t+qTT5+FOFkuURjUWKZ5JgP1S8ZYAh+pfzdO3V5s42E=";
+    hash = "sha256-xLVKDQDOgj4kuTh88Z4DAwn3nPNVZbb+G8l6UW6Lzzc=";
   };
 
-  vendorHash = "sha256-iCVn+MjHwKl5OOAOi3BM/PdtMjO+k8zbOZZU13SzArs=";
+  vendorHash = "sha256-tX361K88qFsGQPrCcg3lmy3L1kOwL186Gn5/s29dKAg=";
   proxyVendor = true;
 
   postPatch = ''
