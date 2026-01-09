From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2025-12-19
Date: Fri, 09 Jan 2026 09:52:40 +0000
Message-ID: <478347.patch.ceccf826d231@nixpkgs.nixlore.dev>
In-Reply-To: <478347@nixpkgs.nixlore.dev>
References: <478347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478347/commits/ceccf826d23128ad111f117f94f15dd788b773de
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/holo-cli/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
index 44dc53470480..ae334035ab0e 100644
--- a/pkgs/by-name/ho/holo-cli/package.nix
+++ b/pkgs/by-name/ho/holo-cli/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "holo-cli";
-  version = "0.5.0-unstable-2025-09-22";
+  version = "0.5.0-unstable-2025-12-19";
 
   src = fetchFromGitHub {
     owner = "holo-routing";
     repo = "holo-cli";
-    rev = "7d99e7de5eb5226728ee57153c03362c90eb65b2";
-    hash = "sha256-O509LNSpak+MJPQheYLPtJQcNGPyZLMHMasKScoVnls=";
+    rev = "bf712cf345be9f861e371b86732a93cea45de52e";
+    hash = "sha256-HHwxjsuhY0g2WWQBpaWPVNBhMlFu8H3ypDDcfWKdbGE=";
   };
 
-  cargoHash = "sha256-bsoxWjOMzRRtFGEaaqK0/adhGpDcejCIY0Pzw1HjQ5U=";
+  cargoHash = "sha256-7/OtT2TdLhFVZeuQOg6xQJFnGJNz/G9mna8vIeh86/k=";
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   # Use rust nightly features
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cmake
     pkg-config
     protobuf
+    pcre2.dev
   ];
   buildInputs = [
     pcre2
