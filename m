From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librice: 0.3.0 -> 0.4.0
Date: Sun, 29 Mar 2026 20:21:43 +0000
Message-ID: <504795.patch.8fe38932a243@nixpkgs.nixlore.dev>
In-Reply-To: <504795@nixpkgs.nixlore.dev>
References: <504795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504795/commits/8fe38932a2432d011b84bb7780af94ae2d2fdf54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librice/package.nix b/pkgs/by-name/li/librice/package.nix
index 464ccad81ed0..de044bc02dcf 100644
--- a/pkgs/by-name/li/librice/package.nix
+++ b/pkgs/by-name/li/librice/package.nix
@@ -17,16 +17,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   #    |                                               ^~~~~~~~~~~~~~~~~~~~
   #    |                                               rice_turn_config_free
   # Unpin when https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-50/elements/sdk/librice.bst moves to newer version.
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "ystreet";
     repo = "librice";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CM+YoeVdWfnT/RjkHP0ILwMOkFEylFaN83B71r+S5Ik=";
+    hash = "sha256-yIPPQfS3svMWgDzo1/XnEBz4TxeyvCDmd5F18uu4IIY=";
   };
 
-  cargoHash = "sha256-GNqzAFAnOYP5tCE4qb9F9XAlinX1xV4QyBWJjqXb5VE=";
+  cargoHash = "sha256-HiuAre8MC7oPnKBNCNTuFH92qX5u7VWxPcfpHUD1HZ8=";
 
   nativeBuildInputs = [
     cargo-c
