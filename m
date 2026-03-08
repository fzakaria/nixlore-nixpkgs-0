From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciigraph: 0.7.3 -> 0.10.0
Date: Sun, 08 Mar 2026 14:50:34 +0000
Message-ID: <497924.patch.58f71ffd8179@nixpkgs.nixlore.dev>
In-Reply-To: <497924@nixpkgs.nixlore.dev>
References: <497924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497924/commits/58f71ffd8179861bbb68d6848536968eaae5dcc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciigraph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asciigraph/package.nix b/pkgs/by-name/as/asciigraph/package.nix
index a3c2b38f3f58..d88f9c0d1ffd 100644
--- a/pkgs/by-name/as/asciigraph/package.nix
+++ b/pkgs/by-name/as/asciigraph/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "asciigraph";
-  version = "0.7.3";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "guptarohit";
     repo = "asciigraph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+4aGkumO42cloHWV8qEEJ5bj8TTdtfXTWGFCgCRE4Mg=";
+    hash = "sha256-VRF7wAiFQSL1PLmV0k2NjzuEKwprnS028FM0loTpmaI=";
   };
 
   vendorHash = null;
