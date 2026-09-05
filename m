From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-sed: 0.1.1 -> 0.2.0
Date: Sat, 05 Sep 2026 00:46:25 +0000
Message-ID: <560066.patch.3ab2a4af27d5@nixpkgs.nixlore.dev>
In-Reply-To: <560066@nixpkgs.nixlore.dev>
References: <560066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560066/commits/3ab2a4af27d53c7c50f9d54b948a6bad968ca787
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-sed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-sed/package.nix b/pkgs/by-name/uu/uutils-sed/package.nix
index c89ac96235db..835c6cba4d30 100644
--- a/pkgs/by-name/uu/uutils-sed/package.nix
+++ b/pkgs/by-name/uu/uutils-sed/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-sed";
-  version = "0.1.1";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "sed";
     tag = finalAttrs.version;
-    hash = "sha256-y1X9nj/quBtisp+6MHFjVKFHrdFnujWTxLWNLvdrADA=";
+    hash = "sha256-KBeZcVFFoiMblonSvtfA9I9udYj9VP5NtjbcLvhQchM=";
   };
 
-  cargoHash = "sha256-N5wwNPjOL3U4bPSONGpjmOBU31Nt/sCVth+JH3xmz/g=";
+  cargoHash = "sha256-5Zo9IvIAjwzW7QY4YDxUN8+Fudz9xhQiwPMuXZ8wx/A=";
 
   meta = {
     changelog = "https://github.com/uutils/sed/releases/tag/${finalAttrs.version}";
