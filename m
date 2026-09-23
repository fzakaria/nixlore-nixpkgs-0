From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reviewdog: 0.21.1 -> 0.21.2
Date: Wed, 23 Sep 2026 14:46:16 +0000
Message-ID: <566221.patch.9048ffaef227@nixpkgs.nixlore.dev>
In-Reply-To: <566221@nixpkgs.nixlore.dev>
References: <566221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566221/commits/9048ffaef2275fd08768395bc4d295c28eadc055
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reviewdog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reviewdog/package.nix b/pkgs/by-name/re/reviewdog/package.nix
index ef3827505ced..2145411a6b33 100644
--- a/pkgs/by-name/re/reviewdog/package.nix
+++ b/pkgs/by-name/re/reviewdog/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "reviewdog";
-  version = "0.21.1";
+  version = "0.21.2";
 
   src = fetchFromGitHub {
     owner = "reviewdog";
     repo = "reviewdog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NEnYaHUC7a4ylKvyZ6iAXjLKeEICki/0ro9rhhLoXZs=";
+    hash = "sha256-9yrQyP72CpjJ0VBtnVtQzl3asJ2TP2xAFSXL+i80/QM=";
   };
 
-  vendorHash = "sha256-k5dLFgYOgwlMUnk1Xb7lyewT9lXdAoCj1HNxshSVE9M=";
+  vendorHash = "sha256-Zj3xWj7Gbz5HUiXr+eSeXLnAoNfxyXuw8J0TRaCYnHU=";
 
   doCheck = false;
 
