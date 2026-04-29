From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jfrog-cli: 2.78.10 -> 2.102.0
Date: Wed, 29 Apr 2026 06:34:03 +0000
Message-ID: <514661.patch.887a63e72d5b@nixpkgs.nixlore.dev>
In-Reply-To: <514661@nixpkgs.nixlore.dev>
References: <514661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514661/commits/887a63e72d5b0dd4619b3fcb86e461e517eb983f
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfrog-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
index b47cbfb3a24e..71b87946f470 100644
--- a/pkgs/by-name/jf/jfrog-cli/package.nix
+++ b/pkgs/by-name/jf/jfrog-cli/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "jfrog-cli";
-  version = "2.78.10";
+  version = "2.102.0";
 
   src = fetchFromGitHub {
     owner = "jfrog";
     repo = "jfrog-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o3H+onnvGFGxUtFRYFHmrEQ5EqQCGP8n/NdqdEHNj84=";
+    hash = "sha256-FcmwlK9HplSqlDdCEJP4OBvvyFYcBrik0Vt6yu6ik8k=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-jzjYFnctUwQUVC59JIsrHTIWCqYiZTurNFLn9zuM+18=";
+  vendorHash = "sha256-JJVp4jlz26Je2dx8XnPPwd5hNbZDMOx2dO9y9v3IMeY=";
 
   checkFlags = "-skip=^TestReleaseBundle";
 
