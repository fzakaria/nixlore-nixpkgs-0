From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ashell: 0.9.0 -> 4
Date: Fri, 28 Aug 2026 17:57:59 +0000
Message-ID: <557459.patch.667aed438ca5@nixpkgs.nixlore.dev>
In-Reply-To: <557459@nixpkgs.nixlore.dev>
References: <557459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557459/commits/667aed438ca5428b5ad1c1ffb791b0c32c91445e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ashell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
index 4beac74e9bd9..2c3202ed648d 100644
--- a/pkgs/by-name/as/ashell/package.nix
+++ b/pkgs/by-name/as/ashell/package.nix
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ashell";
-  version = "0.9.0";
+  version = "4";
 
   src = fetchFromGitHub {
     owner = "MalpenZibo";
     repo = "ashell";
     tag = finalAttrs.version;
-    hash = "sha256-QRNEc2HNqA1tZk/jW/MXDwXda58yNlkw86SCTjH1/1w=";
+    hash = "sha256-EtPsUcdMxZ4CARvQ7lnmpLo6N6yNcPbQLPdd2j/Ng7w=";
   };
 
-  cargoHash = "sha256-bLZcRASBGV9Y/QlDVBdOl2ElZDLI1KUAh5MlOsjmlKs=";
+  cargoHash = "sha256-qr3OtQjMU+9yxIWL6sIAcNeOoq/32zcDY8UX0D/4x+I=";
 
   nativeBuildInputs = [
     pkg-config
