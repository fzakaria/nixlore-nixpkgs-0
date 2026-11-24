From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkanscenegraph: 1.1.16 -> 1.1.17
Date: Tue, 24 Nov 2026 12:27:38 +0000
Message-ID: <592548.patch.183be5e23a56@nixpkgs.nixlore.dev>
In-Reply-To: <592548@nixpkgs.nixlore.dev>
References: <592548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592548/commits/183be5e23a56dce7255bf54b3bcd4f2ef8d892d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkanscenegraph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkanscenegraph/package.nix b/pkgs/by-name/vu/vulkanscenegraph/package.nix
index 1136dcbed047..b809492e6a0d 100644
--- a/pkgs/by-name/vu/vulkanscenegraph/package.nix
+++ b/pkgs/by-name/vu/vulkanscenegraph/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkanscenegraph";
-  version = "1.1.16";
+  version = "1.1.17";
 
   src = fetchFromGitHub {
     owner = "vsg-dev";
     repo = "VulkanSceneGraph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rNnSLRbFi7gWu6ZQ+7xxeF4F8xD4Bdh9fojj+7Ta1A0=";
+    hash = "sha256-irEWIyk0MMh0BE7FmWdkzdzn2QCO0ASYzYUbouPJcKs=";
   };
 
   nativeBuildInputs = [
