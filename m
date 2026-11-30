From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-cli: 5.5.0 -> 5.7.0
Date: Mon, 30 Nov 2026 22:55:47 +0000
Message-ID: <595834.patch.7bcf8c5ecbc1@nixpkgs.nixlore.dev>
In-Reply-To: <595834@nixpkgs.nixlore.dev>
References: <595834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595834/commits/7bcf8c5ecbc1742ee7d4896be84e7f0fc1c6703b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
index 615a861563a8..f008ad3d05e9 100644
--- a/pkgs/by-name/pr/proton-cli/package.nix
+++ b/pkgs/by-name/pr/proton-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "proton-cli";
-  version = "5.5.0";
+  version = "5.7.0";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "roman-16";
     repo = "proton-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NY5qiaJobcTHl7DtQ1IVHNlaw+qumxvFpcZld+QPOJY=";
+    hash = "sha256-Qc/C4vb0ae0pPzqg4SVh+nGZVbQolO/ckpACdvHhp2I=";
   };
 
   vendorHash = "sha256-1nvxDe8O3wlbCXixdIg97qaQg6uqdIxRAKszML2CB0A=";
