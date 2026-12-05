From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubie: 0.28.0 -> 0.28.1
Date: Sat, 05 Dec 2026 07:55:26 +0000
Message-ID: <597837.patch.a244412cd89d@nixpkgs.nixlore.dev>
In-Reply-To: <597837@nixpkgs.nixlore.dev>
References: <597837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597837/commits/a244412cd89deec38ec7797fbb3ffd84548936a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubie/package.nix b/pkgs/by-name/ku/kubie/package.nix
index 71b29bcd89b6..488d299f5fac 100644
--- a/pkgs/by-name/ku/kubie/package.nix
+++ b/pkgs/by-name/ku/kubie/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kubie";
-  version = "0.28.0";
+  version = "0.28.1";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "kubie-org";
     repo = "kubie";
-    sha256 = "sha256-WVmr/P+7gr1efTruoRfRRFIAxH2TnG8xun7PaApXYOo=";
+    sha256 = "sha256-ysbZWPaip8ncNJLC5aLHAjYSMEfZDtg7DSl4CI7NKEI=";
   };
 
   buildNoDefaultFeatures = true;
 
-  cargoHash = "sha256-XKXULsdB4t5CPZVrkoT5H8Aj0AFhhnF31bR4s4dqe3A=";
+  cargoHash = "sha256-Qh1iXyFPxCQzE6ECacceMnAVSjUDaCp7q71prXAHGoE=";
 
   nativeBuildInputs = [
     installShellFiles
