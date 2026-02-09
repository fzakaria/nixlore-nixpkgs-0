From: "Nicholas Ciechanowski" <nicholas@ciech.anow.ski>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lux-cli: 0.25.1 -> 0.25.2
Date: Mon, 09 Feb 2026 02:11:48 +0000
Message-ID: <488556.patch.95aff999f273@nixpkgs.nixlore.dev>
In-Reply-To: <488556@nixpkgs.nixlore.dev>
References: <488556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488556/commits/95aff999f273a8baa0291e3f5f9159eac9f5be25
X-GitHub-Login: ALameLlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 73c31cb0299a..8746347bafd0 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -18,18 +18,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.25.1";
+  version = "0.25.2";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0VPXRO8ApVKToP1/2xJlOxi5UTXSfXkCuHV0hECv4VA=";
+    hash = "sha256-wxVXQIqOenq8MRt6PGKGwuVDRgylGxVNlDMc1gWSCXw=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-GkzTN4DjbzyvLAuiXONyMXm8Bgd9t6tj2cqTi/ir268=";
+  cargoHash = "sha256-A47laM9WvAldFvC3Fz8kkJh1Q8MzOFj1Mmu7ZQS2mI0=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
