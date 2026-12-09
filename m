From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnu-efi: enable strictDeps
Date: Wed, 09 Dec 2026 22:14:17 +0000
Message-ID: <600052.patch.81e579670456@nixpkgs.nixlore.dev>
In-Reply-To: <600052@nixpkgs.nixlore.dev>
References: <600052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600052/commits/81e57967045603ffa265bb20006b5fee02f18f89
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
