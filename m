From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protolens: 0.3.4 -> 0.3.6
Date: Mon, 16 Nov 2026 13:05:57 +0000
Message-ID: <589004.patch.5f0e258cce69@nixpkgs.nixlore.dev>
In-Reply-To: <589004@nixpkgs.nixlore.dev>
References: <589004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589004/commits/5f0e258cce69001a8996bdc6b8790f14a5c5fdb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protolens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protolens/package.nix b/pkgs/by-name/pr/protolens/package.nix
index 28dc204e0dfd..2029fd97125f 100644
--- a/pkgs/by-name/pr/protolens/package.nix
+++ b/pkgs/by-name/pr/protolens/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "protolens";
-  version = "0.3.4";
+  version = "0.3.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "prototools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kM86xUE4yVaDTROjwwXAWh9J4lPVBTAbUfv1lHy+e+k=";
+    hash = "sha256-PTOmgGRMhMrss2HBwgLp7ub7uNVncNVkT63W+7wqk3U=";
   };
 
-  cargoHash = "sha256-XVwjHZGEEm5uCuXX9MPGuKmUg2zf5AdubQR0hz5fxwM=";
+  cargoHash = "sha256-aHobnBJJWsMem2oehd8pNwlrXHdjnY/it20mGK9+N2s=";
 
   # The crate is prototext-lens on crates.io; its program, protolens.
   cargoBuildFlags = [
