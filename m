From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-iam-authenticator: 0.7.11 -> 0.7.24
Date: Sat, 21 Nov 2026 11:01:43 +0000
Message-ID: <591243.patch.2e26d491decf@nixpkgs.nixlore.dev>
In-Reply-To: <591243@nixpkgs.nixlore.dev>
References: <591243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591243/commits/2e26d491decf6f31db3e6676d78248ca5590e882
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-iam-authenticator/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-iam-authenticator/package.nix b/pkgs/by-name/aw/aws-iam-authenticator/package.nix
index aab845a18d92..0e5cd533fc56 100644
--- a/pkgs/by-name/aw/aws-iam-authenticator/package.nix
+++ b/pkgs/by-name/aw/aws-iam-authenticator/package.nix
@@ -6,16 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "aws-iam-authenticator";
-  version = "0.7.11";
+  version = "0.7.24";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "aws-iam-authenticator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ObvzeAqvECQ3wdILg5fLSvANWG19PcWfE+IlN145N+A=";
+    hash = "sha256-14tVf3QxJ0S3oCaeoMgoBu0JbvPtd1O0qkz/wQ2U7AE=";
   };
 
-  vendorHash = "sha256-cEWsTYwWVo7UKcAjXf+dUQ8pboIUnT+0D8yFhD6WSSk=";
+  vendorHash = "sha256-21m9sywBT/6XOrmjMfh6mSMEr2+y99XSE0jACIn6dbQ=";
+  env.GOWORK = "off";
 
   ldflags =
     let
