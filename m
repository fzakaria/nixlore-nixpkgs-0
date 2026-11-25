From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xprin: 0.6.0 -> 0.7.0
Date: Wed, 25 Nov 2026 02:48:11 +0000
Message-ID: <592792.patch.697e1a2a28ab@nixpkgs.nixlore.dev>
In-Reply-To: <592792@nixpkgs.nixlore.dev>
References: <592792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592792/commits/697e1a2a28ab331048547d2d4cd223ad7cc32649
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xprin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xp/xprin/package.nix b/pkgs/by-name/xp/xprin/package.nix
index fdfda87c2af8..8ab58993c22a 100644
--- a/pkgs/by-name/xp/xprin/package.nix
+++ b/pkgs/by-name/xp/xprin/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "xprin";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "crossplane-contrib";
     repo = "xprin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3UtQuG9cCIzyrAbfji4vzmeHsW50gTDZk8bmuEDLgQM=";
+    hash = "sha256-Nh9YAtTB+SlACHR/5nHq8uQ0flmsRBScNAktglFlM4c=";
   };
 
-  vendorHash = "sha256-F16iD1+HHOyawrKLNhhIfHbwyUoXgE6wWQlcii1mcz8=";
+  vendorHash = "sha256-ert+yL6RJKFXkJH3jlIZ5B4biWHjVuBqoPK5yh34c+g=";
 
   subPackages = [
     "cmd/xprin"
