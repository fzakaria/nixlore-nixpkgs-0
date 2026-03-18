From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morse-linux: 2.6 -> 2.7
Date: Wed, 18 Mar 2026 00:38:29 +0000
Message-ID: <500872.patch.ab0f30db956f@nixpkgs.nixlore.dev>
In-Reply-To: <500872@nixpkgs.nixlore.dev>
References: <500872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500872/commits/ab0f30db956f42224af5217c68f19dfcb024fe05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morse-linux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/morse-linux/package.nix b/pkgs/by-name/mo/morse-linux/package.nix
index 7d0a5be31e4f..3f61d49a63da 100644
--- a/pkgs/by-name/mo/morse-linux/package.nix
+++ b/pkgs/by-name/mo/morse-linux/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "morse";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "morse-classic";
     tag = finalAttrs.version;
-    hash = "sha256-wk/Jcp2YWUlecV3OMELD6IWrlj3IC8kh0U4geMxG4fw=";
+    hash = "sha256-KIFvOPPIpjRsXQDgaQuAFmYDcCwp9rOm9yxTFPOtf3E=";
   };
 
   buildInputs = [
