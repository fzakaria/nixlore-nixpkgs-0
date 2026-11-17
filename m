From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aliyun-cli: 3.5.2 -> 3.5.3
Date: Tue, 17 Nov 2026 10:36:06 +0000
Message-ID: <589452.patch.b312da9b3f73@nixpkgs.nixlore.dev>
In-Reply-To: <589452@nixpkgs.nixlore.dev>
References: <589452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589452/commits/b312da9b3f73754456e69db46b48019d53c67d31
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aliyun/aliyun-cli/compare/refs/tags/v3.5.2...v3.5.3

Changelog: https://github.com/aliyun/aliyun-cli/releases/tag/v3.5.3
---
 pkgs/by-name/al/aliyun-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
index 99ebe0e71d0c..a14f611931bd 100644
--- a/pkgs/by-name/al/aliyun-cli/package.nix
+++ b/pkgs/by-name/al/aliyun-cli/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "aliyun-cli";
-  version = "3.5.2";
+  version = "3.5.3";
 
   src = fetchFromGitHub {
     owner = "aliyun";
     repo = "aliyun-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZvHldYiUNNNIoEdoJvqUSs2ZLQAIm5Mt9/EMxbMM/2A=";
+    hash = "sha256-vvFqwvugStTbr9nJcb3ol/JcQs3a91BtqCyxro/6cYE=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-xxbA3fpOetotYcmc3ntRqYkCyHRTzqupCoPm/8FYW1Y=";
+  vendorHash = "sha256-Kos7LtcWD6G9CEpHEtLjBwdMipyrdCAvXacgb6BiQQs=";
 
   subPackages = [ "main" ];
 
