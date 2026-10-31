From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-diet: 1.4.1 -> 1.4.2
Date: Sat, 31 Oct 2026 23:26:06 +0000
Message-ID: <581581.patch.15185fdd8a64@nixpkgs.nixlore.dev>
In-Reply-To: <581581@nixpkgs.nixlore.dev>
References: <581581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581581/commits/15185fdd8a645c58388bb21608264e3639641ec2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-diet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-diet/package.nix b/pkgs/by-name/ca/cargo-diet/package.nix
index 3d93b7688212..d250e2546f34 100644
--- a/pkgs/by-name/ca/cargo-diet/package.nix
+++ b/pkgs/by-name/ca/cargo-diet/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-diet";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "the-lean-crate";
     repo = "cargo-diet";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3xUuMO5Z4ukC+olWNcURqkYEWbSQ73L5i9B/QGDXCgQ=";
+    hash = "sha256-xnsrdOOngflFzQhkfIftI0hk6XYRDyoMPtivN53aRpg=";
   };
 
-  cargoHash = "sha256-SUgH/FV+ezyG/5Bns2pwkCsvuCUihmuKGrtH2mjbcNU=";
+  cargoHash = "sha256-nh+8KDK2zPMjh2VA4LdBK+ALL+hbKU+yYx6KdPGxNbU=";
 
   meta = {
     description = "Help computing optimal include directives for your Cargo.toml manifest";
