From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syft: 1.56.0 -> 1.57.2
Date: Tue, 17 Nov 2026 18:52:57 +0000
Message-ID: <589610.patch.448a8082aab7@nixpkgs.nixlore.dev>
In-Reply-To: <589610@nixpkgs.nixlore.dev>
References: <589610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589610/commits/448a8082aab70b3cc9dc147df41b511cee806785
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syft/package.nix b/pkgs/by-name/sy/syft/package.nix
index cd736403f2e3..a36a33722707 100644
--- a/pkgs/by-name/sy/syft/package.nix
+++ b/pkgs/by-name/sy/syft/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "syft";
-  version = "1.56.0";
+  version = "1.57.2";
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "syft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQAEvZnFn3dKgrCI+CtLs7Bw20y5T0X/NgWoaelkwhI=";
+    hash = "sha256-cgRWFMwN4xkEBhwJO/ya+wBIP17FAXhIk1LA25QSl1A=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   # hash mismatch with darwin
   proxyVendor = true;
 
-  vendorHash = "sha256-eM4RDLcHRoREVmsua4sJMqsH/LZFGzgQBYqIw0XKwdI=";
+  vendorHash = "sha256-MZfuWNnVoowQSKCnJ8zHVoYMGpVDyOG9Ot1bzKqRTuc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
