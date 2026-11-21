From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamguard-cli: 0.18.4 -> 0.19.0
Date: Sat, 21 Nov 2026 17:35:18 +0000
Message-ID: <591385.patch.3879ab8cd292@nixpkgs.nixlore.dev>
In-Reply-To: <591385@nixpkgs.nixlore.dev>
References: <591385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591385/commits/3879ab8cd292b66c6fe6ecaaa6c2b97c085b0292
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamguard-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steamguard-cli/package.nix b/pkgs/by-name/st/steamguard-cli/package.nix
index fc4906db86d1..e608f4dfa97b 100644
--- a/pkgs/by-name/st/steamguard-cli/package.nix
+++ b/pkgs/by-name/st/steamguard-cli/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "steamguard-cli";
-  version = "0.18.4";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "dyc3";
     repo = "steamguard-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zjkFVsc0ANXUYNH0tqFewz0xJSCm9Gyo5Ruy+sJJKrg=";
+    hash = "sha256-etEWylCpC+nm3FiZKqQkhsuyJ3++EuOpi9nZXN0J6GA=";
   };
 
-  cargoHash = "sha256-wEnUCmFX+VGdkwE1ivoCI+BtOr7BI1qY9sQH4IVSiSY=";
+  cargoHash = "sha256-DSzzoKDo8B48TOtYqD8EOcVA2AvXO1mcoOGdRvtAW3M=";
 
   # disable update check
   buildNoDefaultFeatures = true;
