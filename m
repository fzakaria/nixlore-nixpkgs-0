From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxai: 2.5.0 -> 2.6.0
Date: Sat, 05 Dec 2026 04:18:13 +0000
Message-ID: <597791.patch.74f3bf22bc29@nixpkgs.nixlore.dev>
In-Reply-To: <597791@nixpkgs.nixlore.dev>
References: <597791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597791/commits/74f3bf22bc29ac08a16774fbe56bad679dc45afd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
index e25c5225ea6d..8a11848c2584 100644
--- a/pkgs/by-name/tm/tmuxai/package.nix
+++ b/pkgs/by-name/tm/tmuxai/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tmuxai";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "alvinunreal";
     repo = "tmuxai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ktzmcl5J3YHOoU2wvO3rCHYFlO5rOMtR61n5iMt48KE=";
+    hash = "sha256-VvvsKZFVm6HOigyYMGfxuqSiRG6z4mkZr+Z0s0cwoPI=";
   };
 
-  vendorHash = "sha256-qIEjJFqdSkHd8+ZyKZL0anG54jmkpCZmvJTsVCzvGBA=";
+  vendorHash = "sha256-GGoMDyfbCOfxjzrxwTttCPQa3+O7USyNx3Ueg1sZAZ4=";
 
   ldflags = [
     "-s"
