From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-crev: 0.26.5 -> 0.27.1
Date: Sun, 12 Apr 2026 20:49:37 +0000
Message-ID: <509374.patch.cc4c73ecfa36@nixpkgs.nixlore.dev>
In-Reply-To: <509374@nixpkgs.nixlore.dev>
References: <509374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509374/commits/cc4c73ecfa36cf3beb900603b8efaafd3441af3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-crev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-crev/package.nix b/pkgs/by-name/ca/cargo-crev/package.nix
index 482439f20d24..f22bd825cc20 100644
--- a/pkgs/by-name/ca/cargo-crev/package.nix
+++ b/pkgs/by-name/ca/cargo-crev/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-crev";
-  version = "0.26.5";
+  version = "0.27.1";
 
   src = fetchFromGitHub {
     owner = "crev-dev";
     repo = "cargo-crev";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-P6i2RvosI36rrg52kUcdrb5y4Fg0ms/mH5hcOWNgSik=";
+    sha256 = "sha256-ezMpxYrJJ2zqEwCaDu2DFMwd6d/nfPVO6z2Lm4elIYE=";
   };
 
-  cargoHash = "sha256-ZlcKnSVpMxQqstbr/VkR/iT1B0wR5qnh5VLpNpYsTRw=";
+  cargoHash = "sha256-CYvvwgDZ+yAr7kLGEVZLVx7+sZUc5vu85AT5xLJBSbQ=";
 
   preCheck = ''
     export HOME=$(mktemp -d)
