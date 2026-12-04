From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkanscenegraph: 1.1.17 -> 1.1.18
Date: Fri, 04 Dec 2026 10:22:21 +0000
Message-ID: <597450.patch.4ca61fd3ec7f@nixpkgs.nixlore.dev>
In-Reply-To: <597450@nixpkgs.nixlore.dev>
References: <597450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597450/commits/4ca61fd3ec7fd9e1e27f09a94fd5241b5f2f833b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkanscenegraph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkanscenegraph/package.nix b/pkgs/by-name/vu/vulkanscenegraph/package.nix
index b809492e6a0d..c352d3fbc482 100644
--- a/pkgs/by-name/vu/vulkanscenegraph/package.nix
+++ b/pkgs/by-name/vu/vulkanscenegraph/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkanscenegraph";
-  version = "1.1.17";
+  version = "1.1.18";
 
   src = fetchFromGitHub {
     owner = "vsg-dev";
     repo = "VulkanSceneGraph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-irEWIyk0MMh0BE7FmWdkzdzn2QCO0ASYzYUbouPJcKs=";
+    hash = "sha256-Zz5vaibem2P3EFsZlFVpwFXuY2eFX7YZVYcgKCsbtYg=";
   };
 
   nativeBuildInputs = [
