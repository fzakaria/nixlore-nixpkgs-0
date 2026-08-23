From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fixup! sdroxide: init at 1.4.3 [WiP]
Date: Sun, 23 Aug 2026 21:18:41 +0000
Message-ID: <555859.patch.db83c910faa5@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859/commits/db83c910faa5342262e283eb2ba3d03dcb472c0a
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdroxide/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdroxide/package.nix b/pkgs/by-name/sd/sdroxide/package.nix
index 861d19d161dc..26c5455b1859 100644
--- a/pkgs/by-name/sd/sdroxide/package.nix
+++ b/pkgs/by-name/sd/sdroxide/package.nix
@@ -16,11 +16,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-9agV8Y6Vk7CFacm8o6sPJXW23OP+5Ze7kK38QHLmOiU=";
   };
 
+  cargoHash = "sha256-u662PZWoIWdMEfUXiViKu+vs2fagCSZ12P2RYXSx2K4=";
+
+  __structuredAttrs = true;
   buildInputs = [ alsa-lib ];
   nativeBuildInputs = [ pkgconf ];
 
-  cargoHash = "sha256-u662PZWoIWdMEfUXiViKu+vs2fagCSZ12P2RYXSx2K4=";
-
   meta = {
     description = "A native SDR client for many radios, written in Rust, with native and web remote UI";
     homepage = "https://github.com/dividebysandwich/sdroxide";
