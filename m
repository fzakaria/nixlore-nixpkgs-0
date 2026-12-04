From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleeting-plugin-aws: 1.3.2 -> 1.4.0
Date: Fri, 04 Dec 2026 05:51:51 +0000
Message-ID: <597357.patch.318c414d6f54@nixpkgs.nixlore.dev>
In-Reply-To: <597357@nixpkgs.nixlore.dev>
References: <597357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597357/commits/318c414d6f54d9329f47f591daa60124ae66d6ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleeting-plugin-aws/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
index e7b29119b45c..23947999a461 100644
--- a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
+++ b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fleeting-plugin-aws";
-  version = "1.3.2";
+  version = "1.4.0";
 
   src = fetchFromGitLab {
     owner = "gitlab-org/fleeting/plugins";
     repo = "aws";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qpWqoycF8VOHpW8Wz+W0fSL4XdDvIiVcu9NNOyuCkrA=";
+    hash = "sha256-XMkEvVvH9E82lpvAmityNE8kZSjzU9iYcTe28xgT6Ao=";
   };
 
-  vendorHash = "sha256-Cr0vOb2Hs+Wvrgsoapns2QtgPu+MdhI8fWC/UPHTHZU=";
+  vendorHash = "sha256-j2yIcEJ2+0G+W7RELYUYBPz+7pQr6lrOwl0bCRqIhXw=";
 
   # Needed for "fleeting-plugin-aws -version" to not show "dev".
   #
