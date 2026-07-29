From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway: 5.27.0 -> 5.30.1
Date: Wed, 29 Jul 2026 10:00:50 +0000
Message-ID: <547040.patch.9c7f16f06328@nixpkgs.nixlore.dev>
In-Reply-To: <547040@nixpkgs.nixlore.dev>
References: <547040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547040/commits/9c7f16f0632888e7510a31389923fb0400bf5bed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
index dd6947a9b15d..15fcae97d8a4 100644
--- a/pkgs/by-name/ra/railway/package.nix
+++ b/pkgs/by-name/ra/railway/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "railway";
-  version = "5.27.0";
+  version = "5.30.1";
 
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oggPYEVITztEASQ8FRDUGUmynR5kDFxhQL0IXcgama0=";
+    hash = "sha256-Uap7jnGPHjzMPNhc3+zLv1i9FHHL05legu0nSqAq84M=";
   };
 
-  cargoHash = "sha256-hNNdAMYxk3xY44qZLdKLrgra9vibUj42PPJoQUVfHwk=";
+  cargoHash = "sha256-LaRqiASUpE7VMz5HkU754rkFukdpUcOSSTGDhvkKAQI=";
 
   nativeBuildInputs = [
     pkg-config
