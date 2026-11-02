From: "Ran" <jackocsmic@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottom: 0.14.9 -> 0.15.0
Date: Mon, 02 Nov 2026 17:22:33 +0000
Message-ID: <582324.patch.a3a52b520406@nixpkgs.nixlore.dev>
In-Reply-To: <582324@nixpkgs.nixlore.dev>
References: <582324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582324/commits/a3a52b520406be7c7462dc360dac814f589296ef
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index 9d2b6b397aa0..b8a74de8b24b 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bottom";
-  version = "0.14.9";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "ClementTsang";
     repo = "bottom";
     tag = finalAttrs.version;
-    hash = "sha256-Dvo3A8NIYp0URgYSJOxLW/zEA7Gnpqu9pk6hvpagFZE=";
+    hash = "sha256-m3acD03z5wYJqziFEOdBAAzA9EqbL99N/H8YQMBWrMI=";
   };
 
-  cargoHash = "sha256-PYbmqiE8G+or1NEtPxnWIXcHnKIBSjQ3FN/Zafb/BTw=";
+  cargoHash = "sha256-vsVFTkIX5YcMF2HOs2ykcr/9DPnka2uL29WlYnXYjtU=";
 
   nativeBuildInputs = [
     autoAddDriverRunpath
