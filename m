From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsbck: 1.0.5 -> 1.0.6
Date: Sun, 01 Nov 2026 15:25:26 +0000
Message-ID: <581805.patch.4f2f60e85c64@nixpkgs.nixlore.dev>
In-Reply-To: <581805@nixpkgs.nixlore.dev>
References: <581805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581805/commits/4f2f60e85c644bdf77fbadb0b1b7b1777188577e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsbck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/awsbck/package.nix b/pkgs/by-name/aw/awsbck/package.nix
index cd1873e261cb..180bf59c6b6f 100644
--- a/pkgs/by-name/aw/awsbck/package.nix
+++ b/pkgs/by-name/aw/awsbck/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "awsbck";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "beeb";
     repo = "awsbck";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wRk+zMVPMEikoyK4gp3rMKqUzHGBPSzflZa/9QTnRxQ=";
+    hash = "sha256-1AnRXcLWMEOuTO4wpGL08nDPeW+oJpP1Su3zrP1gKMo=";
   };
 
-  cargoHash = "sha256-njhyCY4UxTnStNKJ2m2TZgsF2EcVQdb4hyosZwRq8co=";
+  cargoHash = "sha256-Bmsg50TcpiTIkp/eaXJkkSrUIF0EVkoLg6ZTcLm1t4g=";
 
   # tests run in CI on the source repo
   doCheck = false;
