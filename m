From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betteralign: 0.16.0 -> 0.16.1
Date: Sun, 22 Nov 2026 05:26:55 +0000
Message-ID: <591597.patch.0d4e09f0eca2@nixpkgs.nixlore.dev>
In-Reply-To: <591597@nixpkgs.nixlore.dev>
References: <591597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591597/commits/0d4e09f0eca277196f1e30cf8c06692c4b206874
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betteralign/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/betteralign/package.nix b/pkgs/by-name/be/betteralign/package.nix
index 2db7423d3ad1..6ef6d3df1f85 100644
--- a/pkgs/by-name/be/betteralign/package.nix
+++ b/pkgs/by-name/be/betteralign/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "betteralign";
-  version = "0.16.0";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "dkorunic";
     repo = "betteralign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fx2PnbAEtHUzR5jm9grsrqw44abUULajdp65UrNTxjo=";
+    hash = "sha256-DHF9tr7DalJDmwv3ews7diHjqWUrbb2yl6A+PUgE8+U=";
 
     # Trick for getting accurate commit, source date and timestamp for ldflags
     # Required by upstream https://github.com/dkorunic/betteralign/blob/346baa9c9dd024bfe55302c9d7d0ca46b2734c1c/.goreleaser.yml
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-+kVynSBsZvD+/hObcAnP0+EfVriwtd+efWHpU+qSOuQ=";
+  vendorHash = "sha256-QRBPtgTIVVm3DuU8GfBmvur9o4srO3sLGATim4uHY1o=";
 
   env.CGO_ENABLED = 0;
 
