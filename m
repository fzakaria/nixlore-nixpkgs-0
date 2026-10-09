From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.45.2 -> 0.47.0
Date: Fri, 09 Oct 2026 00:19:43 +0000
Message-ID: <571928.patch.99695e9affcd@nixpkgs.nixlore.dev>
In-Reply-To: <571928@nixpkgs.nixlore.dev>
References: <571928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571928/commits/99695e9affcdd034b2204b1dc4cfbddf8428879a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 0afa496ec95c..8385ba7f7fb7 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -19,18 +19,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.45.2";
+  version = "0.47.0";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pcja7xJX2ONZUG9VbmeAJfmvg9VAZ51xrZDNz0IMe18=";
+    hash = "sha256-fN92qNmDzdtPKR7ceZEq09hAF+JF6pScl9Ifas1g2rs=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-DUbbV7pyGxmnQ1I/KuiUQ0oUf5JJ1pPzo+6rApe0TLo=";
+  cargoHash = "sha256-awVXhDDm6BaBEWxgBZlHHFILFgO2r6YF+Kcu9wV3hxs=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
