From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fuse-emulator: enable tests
Date: Wed, 11 Nov 2026 18:40:09 +0000
Message-ID: <586850.patch.da28ec4a36cc@nixpkgs.nixlore.dev>
In-Reply-To: <586850@nixpkgs.nixlore.dev>
References: <586850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586850/commits/da28ec4a36cc79d37919115d42e075cd5a2ebff3
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuse-emulator/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fu/fuse-emulator/package.nix b/pkgs/by-name/fu/fuse-emulator/package.nix
index 15f039b7015d..4e4fc4398e8f 100644
--- a/pkgs/by-name/fu/fuse-emulator/package.nix
+++ b/pkgs/by-name/fu/fuse-emulator/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--enable-desktop-integration" ];
 
   enableParallelBuilding = true;
+  doCheck = true;
 
   meta = {
     homepage = "https://fuse-emulator.sourceforge.net/";
