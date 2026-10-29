From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-y-icons: 1.9.7 -> 1.9.8
Date: Thu, 29 Oct 2026 01:09:36 +0000
Message-ID: <580332.patch.ad28ff5a81e8@nixpkgs.nixlore.dev>
In-Reply-To: <580332@nixpkgs.nixlore.dev>
References: <580332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580332/commits/ad28ff5a81e88160f6d027a9639d5d0cc3955cb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-y-icons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-y-icons/package.nix b/pkgs/by-name/mi/mint-y-icons/package.nix
index bbac4ec0655e..37dd6c7dc3ae 100644
--- a/pkgs/by-name/mi/mint-y-icons/package.nix
+++ b/pkgs/by-name/mi/mint-y-icons/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-y-icons";
-  version = "1.9.7";
+  version = "1.9.8";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-y-icons";
     rev = version;
-    hash = "sha256-EBVjQgCOStNFLUwuQLvFTN+695s93TpINdXJezeDOA0=";
+    hash = "sha256-Dunh5RS8MVw5tT5menjzgEYTu/vJa+QCW1nngiH6C3Y=";
   };
 
   propagatedBuildInputs = [
