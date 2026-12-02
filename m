From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] entire: 0.13.5 -> 0.13.6
Date: Wed, 02 Dec 2026 18:37:34 +0000
Message-ID: <596747.patch.d0ef5ee46d1f@nixpkgs.nixlore.dev>
In-Reply-To: <596747@nixpkgs.nixlore.dev>
References: <596747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596747/commits/d0ef5ee46d1f82838e554da410483d14b4670ae4
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
index 6369abe51c0c..94597b71c47a 100644
--- a/pkgs/by-name/en/entire/package.nix
+++ b/pkgs/by-name/en/entire/package.nix
@@ -13,16 +13,16 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "entire";
-  version = "0.13.5";
+  version = "0.13.6";
 
   src = fetchFromGitHub {
     owner = "entireio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eN8XTD0uw+TVtSCKhsQKPF7WeFErgFwhazMVh65pWiA=";
+    hash = "sha256-YISMBcYgKR1AKDUbvSgDPlUz6yJYnSoApS16NdI9PrQ=";
   };
 
-  vendorHash = "sha256-/0dek0VPV2GOC8uGrFXJPFSm+T5eWNr91WaVZOQHl+U=";
+  vendorHash = "sha256-cN2Qr6SMR6eUlF108QKQyf7KMMRcxDJSFwATSj9iMUo=";
 
   subPackages = [
     "cmd/entire"
