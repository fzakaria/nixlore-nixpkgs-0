From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-iam-authenticator: 0.7.24 -> 0.7.25
Date: Fri, 04 Dec 2026 21:48:28 +0000
Message-ID: <597680.patch.a4f58e0f1315@nixpkgs.nixlore.dev>
In-Reply-To: <597680@nixpkgs.nixlore.dev>
References: <597680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597680/commits/a4f58e0f131589a7c36a5fd5ecbf64f1fcbe059f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-iam-authenticator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-iam-authenticator/package.nix b/pkgs/by-name/aw/aws-iam-authenticator/package.nix
index 0e5cd533fc56..069e41bdec30 100644
--- a/pkgs/by-name/aw/aws-iam-authenticator/package.nix
+++ b/pkgs/by-name/aw/aws-iam-authenticator/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "aws-iam-authenticator";
-  version = "0.7.24";
+  version = "0.7.25";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "aws-iam-authenticator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-14tVf3QxJ0S3oCaeoMgoBu0JbvPtd1O0qkz/wQ2U7AE=";
+    hash = "sha256-5Lj+HrS89JMFrn5XWlCN/4lu2Q8NIU6wSs2vAu4qiGc=";
   };
 
-  vendorHash = "sha256-21m9sywBT/6XOrmjMfh6mSMEr2+y99XSE0jACIn6dbQ=";
+  vendorHash = "sha256-YbWCIbqgrmLO0O2WdTbP//xvcIytDcRl0fyyZHdmnPY=";
   env.GOWORK = "off";
 
   ldflags =
