From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-gadget: 0.56.2 -> 0.57.0
Date: Fri, 16 Oct 2026 19:46:02 +0000
Message-ID: <574958.patch.759b0226abda@nixpkgs.nixlore.dev>
In-Reply-To: <574958@nixpkgs.nixlore.dev>
References: <574958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574958/commits/759b0226abda17c155caa2bf1f79b791c04e20f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-gadget/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-gadget/package.nix b/pkgs/by-name/ku/kubectl-gadget/package.nix
index dec0b4c26739..3edc0e36096b 100644
--- a/pkgs/by-name/ku/kubectl-gadget/package.nix
+++ b/pkgs/by-name/ku/kubectl-gadget/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-gadget";
-  version = "0.56.2";
+  version = "0.57.0";
 
   src = fetchFromGitHub {
     owner = "inspektor-gadget";
     repo = "inspektor-gadget";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lr5w3NFs1h1wB+DiYW715BF/QbFSW/YcDdfR3u0/Zgs=";
+    hash = "sha256-OersBefg5OIXB9wyoiojyePHto12Zw7CwFP25QJEMP8=";
   };
 
-  vendorHash = "sha256-ZhXIMgyaQE4pDEhckX19H0tXRhoM5iwwD3jNymzrffU=";
+  vendorHash = "sha256-CPYedHyeQ80SDKVgAUiZxaeemDR33ye3S6lg0I4bD30=";
 
   env.CGO_ENABLED = 0;
 
