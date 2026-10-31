From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lambda-rie: 1.37 -> 1.38
Date: Sat, 31 Oct 2026 00:34:41 +0000
Message-ID: <581202.patch.29070e53c406@nixpkgs.nixlore.dev>
In-Reply-To: <581202@nixpkgs.nixlore.dev>
References: <581202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581202/commits/29070e53c4062b9f5623498e7aebbfc86595d162
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lambda-rie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lambda-rie/package.nix b/pkgs/by-name/aw/aws-lambda-rie/package.nix
index f8b1f067b9fa..7d760084a4b9 100644
--- a/pkgs/by-name/aw/aws-lambda-rie/package.nix
+++ b/pkgs/by-name/aw/aws-lambda-rie/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "aws-lambda-runtime-interface-emulator";
-  version = "1.37";
+  version = "1.38";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lambda-runtime-interface-emulator";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9mXpA3ykMJbapLXeD0Dcb4AWXt2kWHUhg1YdSseCsgs=";
+    sha256 = "sha256-8FEaz2uL+GX70qGRmGcCWnXYb87b4aaBLAfirLZZPJQ=";
   };
 
-  vendorHash = "sha256-+7BuDaN1ns63cQOMKuRMjBo9GnLrmsubx/KppUsyheY=";
+  vendorHash = "sha256-vC3x2Bd246zAJDKP26Whbz34G/mgjuYBJIAjDyOsonw=";
 
   # disabled because I lack the skill
   doCheck = false;
