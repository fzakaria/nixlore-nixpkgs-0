From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefoxpwa-unwrapped: 2.20.1 -> 2.21.0
Date: Mon, 07 Dec 2026 10:47:24 +0000
Message-ID: <598708.patch.82940369531b@nixpkgs.nixlore.dev>
In-Reply-To: <598708@nixpkgs.nixlore.dev>
References: <598708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598708/commits/82940369531bc460c0b1ee9e54a98b52c4c70592
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/filips123/PWAsForFirefox/compare/v2.20.1...v2.21.0

Changelog: https://github.com/filips123/PWAsForFirefox/releases/tag/v2.21.0
---
 pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
index 803736aab366..0a3f70ac11fb 100644
--- a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
@@ -18,19 +18,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "firefoxpwa-unwrapped";
-  version = "2.20.1";
+  version = "2.21.0";
 
   src = fetchFromGitHub {
     owner = "filips123";
     repo = "PWAsForFirefox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kOtdGRW2DN0qQLrtvbsywBdGlM/1cboQGu2NM7cO8E8=";
+    hash = "sha256-y8nmriRWd2flopxuuq87Zr+mpBR/ZfIONuVayuQ2gE8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/native";
   buildFeatures = [ "immutable-runtime" ];
 
-  cargoHash = "sha256-Uxi/ujhtRK8TbRZTj7cQB9P7hD5Qao7K2rqeNXWLhXQ=";
+  cargoHash = "sha256-WxkFYKB/uPIhUOobKHr7mO3dydEUjEYAETgtcBn9jJs=";
 
   preConfigure = ''
     sed -i 's;version = "0.0.0";version = "${finalAttrs.version}";' Cargo.toml
