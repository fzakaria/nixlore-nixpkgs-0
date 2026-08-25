From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwe: 0.19.1 -> 0.20.1
Date: Tue, 25 Aug 2026 09:33:30 +0000
Message-ID: <556353.patch.3fd1cadf889d@nixpkgs.nixlore.dev>
In-Reply-To: <556353@nixpkgs.nixlore.dev>
References: <556353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556353/commits/3fd1cadf889d1de0a6a2a64d6c0dac9e068470fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index 3fb0acccc2ce..e9076421d30b 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iwe";
-  version = "0.19.1";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "iwe-org";
     repo = "iwe";
     tag = "iwe-v${finalAttrs.version}";
-    hash = "sha256-rNhOwq9Hk+59MgS2lPL9UfsiJnaMJmDXZKAGZWpJhv4=";
+    hash = "sha256-ZG/MbIjKmtG3JQr+G50iagCyNb6wOZymqgT/LHOSMm4=";
   };
 
-  cargoHash = "sha256-MGtm68g2msoCkceAn4ewp3x9hD8r9TEQAX/h1niQVb8=";
+  cargoHash = "sha256-RH3GGiOFc2B1c+DyEhM0rDizi1byZfbbqglhSyQaK14=";
 
   cargoBuildFlags = [
     "--package=iwe"
