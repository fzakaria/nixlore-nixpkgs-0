From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuptime: 5.2.4 -> 5.2.6
Date: Sat, 24 Jan 2026 18:54:43 +0000
Message-ID: <483428.patch.b0e2a9b51061@nixpkgs.nixlore.dev>
In-Reply-To: <483428@nixpkgs.nixlore.dev>
References: <483428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483428/commits/b0e2a9b51061f0ecc34f9f6bfe14a677d7568acb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuptime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuptime/package.nix b/pkgs/by-name/tu/tuptime/package.nix
index c0eaf6ac9991..1e5d02d221b1 100644
--- a/pkgs/by-name/tu/tuptime/package.nix
+++ b/pkgs/by-name/tu/tuptime/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuptime";
-  version = "5.2.4";
+  version = "5.2.6";
 
   src = fetchFromGitHub {
     owner = "rfmoz";
     repo = "tuptime";
     rev = finalAttrs.version;
-    sha256 = "sha256-pYGtgv9hPBG/URD2nOWg6qJYYLtlqLW+t5mCLpzKlEc=";
+    sha256 = "sha256-ESdhp65OclwhbqXjC5bA+qTx22H5haINZPg7G1PXnaI=";
   };
 
   nativeBuildInputs = [
