From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmage: 1.4.60-dev_2026-06-28_13-19 -> 1.4.62-dev_2026-10-03_20-47
Date: Thu, 29 Oct 2026 00:58:07 +0000
Message-ID: <580326.patch.4baf50b7d642@nixpkgs.nixlore.dev>
In-Reply-To: <580326@nixpkgs.nixlore.dev>
References: <580326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580326/commits/4baf50b7d6427297ff6814b9e106644b39eddd6c
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index e095fc9f99af..f92078189cad 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmage";
-  version = "1.4.60-dev_2026-06-28_13-19";
+  version = "1.4.62-dev_2026-10-03_20-47";
 
   src = fetchurl {
     url = "https://xmage.today/files/mage-full_${finalAttrs.version}.zip";
-    sha256 = "sha256-n6g38rE19ZSyipoOp3cnLTsJirLRXeLF1ft7gvx3bVs=";
+    sha256 = "sha256-0lYlGuQRVWOCM8LLIKf+yC8/Lep6Rol2aRZkxV41exY=";
   };
 
   preferLocalBuild = true;
