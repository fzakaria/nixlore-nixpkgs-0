From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-cli: 2.0 -> .2.0
Date: Wed, 19 Aug 2026 11:38:10 +0000
Message-ID: <554258.patch.39b40777355d@nixpkgs.nixlore.dev>
In-Reply-To: <554258@nixpkgs.nixlore.dev>
References: <554258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554258/commits/39b40777355d809576c2dff5e7f30abadcfdff6c
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdf-cli/package.nix b/pkgs/by-name/pd/pdf-cli/package.nix
index 85fc0e7dc6ce..dfbd564899b0 100644
--- a/pkgs/by-name/pd/pdf-cli/package.nix
+++ b/pkgs/by-name/pd/pdf-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pdf-cli";
-  version = "2.0";
+  version = ".2.0";
 
   src = fetchFromGitHub {
     owner = "Yujonpradhananga";
     repo = "pdf-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TvfSauT9UWjQjkzQtepEVyxm/LaiCANmxMtVmjiw8kI=";
+    hash = "sha256-DIHLwHXV3C3WcA5C+01da0a4Eb7KCpJjGb2fVxdQSVg=";
   };
 
   vendorHash = "sha256-LCIv135ywuq494hZbrKdbqkGPSsSlSkVQ9hCE8i7www=";
