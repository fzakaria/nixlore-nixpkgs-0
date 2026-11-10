From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdctl: 2.4.1 -> 2.4.2
Date: Tue, 10 Nov 2026 05:52:35 +0000
Message-ID: <585930.patch.2301ffb2cd1b@nixpkgs.nixlore.dev>
In-Reply-To: <585930@nixpkgs.nixlore.dev>
References: <585930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585930/commits/2301ffb2cd1b463b3171d491e14ca170f1d795eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
index 5acefc4a0013..704960bf4089 100644
--- a/pkgs/by-name/ne/nerdctl/package.nix
+++ b/pkgs/by-name/ne/nerdctl/package.nix
@@ -14,16 +14,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nerdctl";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "nerdctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zsYVV34ud1yegNm67Aq+rBNb4C0tjToHOuCVGyr2Pjo=";
+    hash = "sha256-Z8i/H1SnAIYp9I2VAWkBLVO995bTNvFErZ4mUK2Lcdw=";
   };
 
-  vendorHash = "sha256-MI+SpB9xFWMOQES5rL3nwLbFctwsvkyy7yoyxRCHc7M=";
+  vendorHash = "sha256-LD5GULfYgyVdTzVglwgiZbV4HQ9imz7nqi8jsGyeYs4=";
 
   nativeBuildInputs = [
     makeWrapper
