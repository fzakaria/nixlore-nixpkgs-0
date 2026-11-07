From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] hdf5: use modern src tag argument
Date: Sat, 07 Nov 2026 20:29:03 +0000
Message-ID: <584675.patch.2453fcfc6319@nixpkgs.nixlore.dev>
In-Reply-To: <584675@nixpkgs.nixlore.dev>
References: <584675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584675/commits/2453fcfc6319407cc110111c9d7e545d21889231
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 3624eec902c6..a19b79407828 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "HDFGroup";
     repo = "hdf5";
-    rev = "hdf5_${finalAttrs.version}";
+    tag = "hdf5_${finalAttrs.version}";
     hash = "sha256-mJTax+VWAL3Amkq3Ij8fxazY2nfpMOTxYMUQlTvY/rg=";
   };
 
