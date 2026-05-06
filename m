From: "Roman" <roman@lerchster.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] proton-cli: 1.7.0 -> 1.8.0
Date: Wed, 06 May 2026 21:01:01 +0000
Message-ID: <517435.patch.f46f59515ade@nixpkgs.nixlore.dev>
In-Reply-To: <517435@nixpkgs.nixlore.dev>
References: <517435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517435/commits/f46f59515ade8ee3c9b0a5213587ea7caf50e29b
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
index 149950dda33a..2344875ecc34 100644
--- a/pkgs/by-name/pr/proton-cli/package.nix
+++ b/pkgs/by-name/pr/proton-cli/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "proton-cli";
-  version = "1.7.0";
+  version = "1.8.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "roman-16";
     repo = "proton-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cUAHeNzJu9hZRSrLdJXk3LbA8Wo/CR0kfqQSKxMBdXA=";
+    hash = "sha256-pEQfLb17RfRe6GwE7NnMpIamabYtM/lkknDWWpHgVsU=";
   };
 
-  vendorHash = "sha256-75zPvpyGHgmQRhWdkQWdWafkMgpWvLKwAoaRXDwmO3k=";
+  vendorHash = "sha256-H4q7b+NfiktjWRyStV9/lXF9fuAkApepq6l6CNV/5co=";
 
   subPackages = [ "." ];
 
