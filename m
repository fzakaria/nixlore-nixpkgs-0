From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] selinux-refpolicy: 2.20250213 -> 2.20250923
Date: Sun, 01 Feb 2026 03:03:40 +0000
Message-ID: <485821.patch.ee4924dc4aa7@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/ee4924dc4aa79a28408e780ef2ac7a07aab06e86
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selinux-refpolicy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/selinux-refpolicy/package.nix b/pkgs/by-name/se/selinux-refpolicy/package.nix
index 803f0ab75f1f..4eba28263afc 100644
--- a/pkgs/by-name/se/selinux-refpolicy/package.nix
+++ b/pkgs/by-name/se/selinux-refpolicy/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "selinux-refpolicy";
-  version = "2.20250213";
+  version = "2.20250923";
 
   src = fetchFromGitHub {
     owner = "SELinuxProject";
     repo = "refpolicy";
     tag = "RELEASE_${lib.versions.major finalAttrs.version}_${lib.versions.minor finalAttrs.version}";
-    hash = "sha256-VsQRqigGwSVJ52uqFj1L2xzQqbWwQ/YaFI5Rsn/HbP8=";
+    hash = "sha256-A7bC/44Swt1pe9qAubrOIVEJpsXeCkJUaftLHqq3EmM=";
   };
 
   nativeBuildInputs = [
