From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergohaven-entropy: 0.4.0 -> 0.7
Date: Sun, 18 Oct 2026 11:47:32 +0000
Message-ID: <575579.patch.ec557777bdd4@nixpkgs.nixlore.dev>
In-Reply-To: <575579@nixpkgs.nixlore.dev>
References: <575579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575579/commits/ec557777bdd4cef5908a586fbc4c064e05de77f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergohaven-entropy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
index aa109295306e..c353a881a0d4 100644
--- a/pkgs/by-name/er/ergohaven-entropy/package.nix
+++ b/pkgs/by-name/er/ergohaven-entropy/package.nix
@@ -35,16 +35,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ergohaven-entropy";
-  version = "0.4.0";
+  version = "0.7";
 
   src = fetchFromGitHub {
     owner = "ergohaven";
     repo = "entropy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WQ7QHBy7XpikEoihSLNv4IJ8uqawlqptnb+llZjkLQk=";
+    hash = "sha256-RnmEs0UIGjcr0YX58LIP4IOmzU5b7iIj307dkJPU2nI=";
   };
 
-  cargoHash = "sha256-ux777GxggvnxP1Gqu7052G1LZnb2z3SAmRi3g48VkFA=";
+  cargoHash = "sha256-HEW2m5EDitLTv8tPqTI4pGI+gyFidMdW/Uv/dmg5f8I=";
 
   __structuredAttrs = true;
 
