From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd-efi: 1.7 -> 1.8
Date: Fri, 03 Oct 2025 14:41:53 +0000
Message-ID: <448252.patch.9e5be5a4ced5@nixpkgs.nixlore.dev>
In-Reply-To: <448252@nixpkgs.nixlore.dev>
References: <448252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448252/commits/9e5be5a4ced58a1d67de0c0d7595bb85e8d80eef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd-efi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index 8e6427d6fa39..1f30eec83957 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd-efi";
-  version = "1.7";
+  version = "1.8";
 
   src = fetchFromGitHub {
     owner = "fwupd";
     repo = "fwupd-efi";
     rev = "${finalAttrs.version}";
-    hash = "sha256-PcVqnnFrxedkhYgm+8EUF2I65R5gTXqbVrk69Pw1m1g=";
+    hash = "sha256-resmgi+t1YahXWxt1ZPgAXW3L0ejBclwcA8W8AS31is=";
   };
 
   nativeBuildInputs = [
