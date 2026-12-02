From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.5.11 -> 0.6.0
Date: Wed, 02 Dec 2026 10:42:17 +0000
Message-ID: <596548.patch.5ccf9ba79a63@nixpkgs.nixlore.dev>
In-Reply-To: <596548@nixpkgs.nixlore.dev>
References: <596548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596548/commits/5ccf9ba79a63974adf590f7fecc83f6587d16b64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index c2bd8ff99f5d..e3b1794c3e7b 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.5.11";
+  version = "0.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y26lBMUNaBKRdjHjfuYDBkVSRA5N/cCmIbCJKdynp0E=";
+    hash = "sha256-SkZNhy6vk3LSbHJ9DylwOxavBIIu7rXUTifQKsnjyaw=";
   };
 
-  cargoHash = "sha256-qpZQ9aSB2WB6XyHw/57w4BYKNwZ8l2InLyw6bwji3YI=";
+  cargoHash = "sha256-E6Zgxh/m9+2/jevdOGaMThfG6BZh2TpDUeeXcYYQ39Y=";
 
   nativeBuildInputs = [
     installShellFiles
