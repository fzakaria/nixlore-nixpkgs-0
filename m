From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluetui: 0.8.1 -> 0.8.2
Date: Thu, 08 Oct 2026 02:03:17 +0000
Message-ID: <571585.patch.b113730bf2ba@nixpkgs.nixlore.dev>
In-Reply-To: <571585@nixpkgs.nixlore.dev>
References: <571585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571585/commits/b113730bf2ba1e7c050cd956f60925683f770f4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluetui/package.nix b/pkgs/by-name/bl/bluetui/package.nix
index ac87b433dd84..f077b0e97b35 100644
--- a/pkgs/by-name/bl/bluetui/package.nix
+++ b/pkgs/by-name/bl/bluetui/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bluetui";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "pythops";
     repo = "bluetui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K+QAU9/XdGZonsKjBXbPbpJhWIHyaqxP6eb670n81LU=";
+    hash = "sha256-gOmPWkn5RznvmxPsAJUFXYNTBoZV/v42S3w1bpZeWt0=";
   };
 
-  cargoHash = "sha256-i77j7hKtVxDDiHEBz5E7iwGXWYg0f/NfwFnN71QfgPU=";
+  cargoHash = "sha256-dWDkbje4JtGnRWsnmiLZ4GI3ZfL9cImp+9Pb+nzSyLA=";
 
   nativeBuildInputs = [
     pkg-config
