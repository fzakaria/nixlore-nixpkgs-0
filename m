From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxai: 2.4.0 -> 2.5.0
Date: Sun, 01 Nov 2026 17:35:36 +0000
Message-ID: <581850.patch.46bd931d764f@nixpkgs.nixlore.dev>
In-Reply-To: <581850@nixpkgs.nixlore.dev>
References: <581850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581850/commits/46bd931d764fbe8132b192a63506149ff596534b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
index 5caace278ac3..e25c5225ea6d 100644
--- a/pkgs/by-name/tm/tmuxai/package.nix
+++ b/pkgs/by-name/tm/tmuxai/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tmuxai";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "alvinunreal";
     repo = "tmuxai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KMPtHiPbh/nPMLoNzmYHw/UQ29j6n8Z3HddA4B/uA6c=";
+    hash = "sha256-Ktzmcl5J3YHOoU2wvO3rCHYFlO5rOMtR61n5iMt48KE=";
   };
 
-  vendorHash = "sha256-9tMT84mf8XfDOn55JNtHhLa4F4Y+0j0vpn14JtICzvY=";
+  vendorHash = "sha256-qIEjJFqdSkHd8+ZyKZL0anG54jmkpCZmvJTsVCzvGBA=";
 
   ldflags = [
     "-s"
