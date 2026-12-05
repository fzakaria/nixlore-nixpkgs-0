From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-caps-viewer: 4.13 -> 4.14
Date: Sat, 05 Dec 2026 18:38:17 +0000
Message-ID: <598056.patch.6b2b954062a1@nixpkgs.nixlore.dev>
In-Reply-To: <598056@nixpkgs.nixlore.dev>
References: <598056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598056/commits/6b2b954062a145491c9aa5e8a13778ebe563035a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-caps-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
index 0571dcd2455e..0d5e13f9e67d 100644
--- a/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
+++ b/pkgs/by-name/vu/vulkan-caps-viewer/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-caps-viewer";
-  version = "4.13";
+  version = "4.14";
 
   src = fetchFromGitHub {
     owner = "SaschaWillems";
     repo = "VulkanCapsViewer";
     tag = finalAttrs.version;
-    hash = "sha256-PXJACyEIv9stechF8QiNOEMN1vA8QZPZ7K3bsyWFgaI=";
+    hash = "sha256-V4C5vbnXchN5FzCsZcptsNpwJUN249/aoqKvcbvVi4I=";
     # Note: this derivation strictly requires vulkan-header to be the same it was developed against.
     # To help us, they've put it in a git-submodule.
     # The result will work with any vulkan-loader version.
