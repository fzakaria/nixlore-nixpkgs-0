From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnu-efi: enable strictDeps
Date: Wed, 09 Dec 2026 22:14:17 +0000
Message-ID: <600052.patch.7c83ff433c74@nixpkgs.nixlore.dev>
In-Reply-To: <600052@nixpkgs.nixlore.dev>
References: <600052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600052/commits/7c83ff433c7444a5ce262f4d33df2dd3f5b649c2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 4b32b3be8ecd..9ed5e1ebc850 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ pciutils ];
 
+  strictDeps = true;
+
   hardeningDisable = [ "stackprotector" ];
 
   makeFlags = [
