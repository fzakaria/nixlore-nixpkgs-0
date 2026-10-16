From: "Kirill Samoylenkov" <geekiot+github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ergohaven-entropy: 0.3.20 -> 0.4.0
Date: Fri, 16 Oct 2026 08:01:45 +0000
Message-ID: <574748.patch.08f8c7cd70f2@nixpkgs.nixlore.dev>
In-Reply-To: <574748@nixpkgs.nixlore.dev>
References: <574748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574748/commits/08f8c7cd70f2e27eb64b43aa6f24b7e9c431a72c
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergohaven-entropy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
index 0fbfe3c5591b..274cf3d0546b 100644
--- a/pkgs/by-name/er/ergohaven-entropy/package.nix
+++ b/pkgs/by-name/er/ergohaven-entropy/package.nix
@@ -35,16 +35,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ergohaven-entropy";
-  version = "0.3.20";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "ergohaven";
     repo = "entropy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8RvndwWHNnktqGXDzBOml8jBzHTH6SRtiwx/qIpuYq8=";
+    hash = "sha256-WQ7QHBy7XpikEoihSLNv4IJ8uqawlqptnb+llZjkLQk=";
   };
 
-  cargoHash = "sha256-8Gbdf2BLF2QYDXwYp1rCUEfjE62/sQLc+6vm5avIppo=";
+  cargoHash = "sha256-ux777GxggvnxP1Gqu7052G1LZnb2z3SAmRi3g48VkFA=";
 
   __structuredAttrs = true;
 
