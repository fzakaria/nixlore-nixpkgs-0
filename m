From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] to-html: 0.1.6 -> 0.2.0
Date: Sun, 05 Jul 2026 04:41:26 +0000
Message-ID: <538577.patch.5826e73fea5f@nixpkgs.nixlore.dev>
In-Reply-To: <538577@nixpkgs.nixlore.dev>
References: <538577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538577/commits/5826e73fea5fad55945278cf95993feeec2b00bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/to-html/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/to-html/package.nix b/pkgs/by-name/to/to-html/package.nix
index 8a2d83ae0106..96c6e0002dbb 100644
--- a/pkgs/by-name/to/to-html/package.nix
+++ b/pkgs/by-name/to/to-html/package.nix
@@ -9,17 +9,17 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  version = "0.1.6";
+  version = "0.2.0";
   pname = "to-html";
 
   src = fetchFromGitHub {
     owner = "Aloso";
     repo = "to-html";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eNFt9/yK4oHOspNM8PMTewhx8APaHzmgNdrWqrUuQSU=";
+    hash = "sha256-6gmctDk4zQgH0tyjVfUAFj6kGEe+0B44vEnQIyC7l9k=";
   };
 
-  cargoHash = "sha256-EeR0nzTKQ4fB/tXuPIWokSNBQIthGpxSySsASo74A/A=";
+  cargoHash = "sha256-r/gd8yjR7xgI0n7u+NvaoAD6ZHrGPoQ6RVnQlhYsCbI=";
 
   # Requires external resources
   doCheck = false;
