From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocom: 1.1.3 -> 1.2.0
Date: Sun, 09 Aug 2026 15:02:46 +0000
Message-ID: <550816.patch.f45d236b9fb9@nixpkgs.nixlore.dev>
In-Reply-To: <550816@nixpkgs.nixlore.dev>
References: <550816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550816/commits/f45d236b9fb921e92c4cc870d09e69e860d44f98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cocom/package.nix b/pkgs/by-name/co/cocom/package.nix
index abc57881b8dd..850c1de45cb2 100644
--- a/pkgs/by-name/co/cocom/package.nix
+++ b/pkgs/by-name/co/cocom/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cocom";
-  version = "1.1.3";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "LamdaLamdaLamda";
     repo = "cocom";
     rev = "v${finalAttrs.version}";
-    sha256 = "0sl4ivn95sr5pgw2z877gmhyfc4mk9xr457i5g2i4wqnf2jmy14j";
+    sha256 = "sha256-cupe6O/b1aXpve84sv8pW7hrJKMUfWcieM6LwsoRj5o=";
   };
 
-  cargoHash = "sha256-kfseD0dYNC1IFAamLJee7LozGppE2mZgBMCUHJC0dP4=";
+  cargoHash = "sha256-ekgdz95JdWYBUU3pRoCFT7QuagXHEjl5rLoW8CrLVdw=";
 
   # Tests require network access
   doCheck = false;
