From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-speed-cli: 1.0.11 -> 1.0.12
Date: Wed, 11 Nov 2026 07:28:45 +0000
Message-ID: <586589.patch.7a2dcb35e6e7@nixpkgs.nixlore.dev>
In-Reply-To: <586589@nixpkgs.nixlore.dev>
References: <586589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586589/commits/7a2dcb35e6e7bb7dc10bf07b11749af6e6faa699
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-speed-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
index 4e1d683de87d..fe067541734b 100644
--- a/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
+++ b/pkgs/by-name/cl/cloudflare-speed-cli/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloudflare-speed-cli";
-  version = "1.0.11";
+  version = "1.0.12";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kavehtehrani";
     repo = "cloudflare-speed-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WQKEQEzdoZaxpxDrLQ9lCppUNQNL6EI1q5pr12AYW4o=";
+    hash = "sha256-xZsAwUED3xvhme0KSJAFFUGth081c85S36x3jsnebS4=";
   };
 
-  cargoHash = "sha256-7gI5kmYVDSCl2SKSwrJRWF1N5Og1JpV9eUkqXkDogCw=";
+  cargoHash = "sha256-QrYrKXh5hZYDC5IGho/xEgeXT2W2ohUXcP0qjZIsIs0=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
