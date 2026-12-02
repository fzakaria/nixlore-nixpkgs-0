From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nextest: 0.9.151 -> 0.9.152
Date: Wed, 02 Dec 2026 07:11:46 +0000
Message-ID: <596456.patch.0d8dc65a11d1@nixpkgs.nixlore.dev>
In-Reply-To: <596456@nixpkgs.nixlore.dev>
References: <596456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596456/commits/0d8dc65a11d1407c5bda3e36faf7a9d02b805915
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-nextest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index 6ac1014e19df..1cedff6ff702 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -9,13 +9,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-nextest";
-  version = "0.9.151";
+  version = "0.9.152";
 
   src = fetchFromGitHub {
     owner = "nextest-rs";
     repo = "nextest";
     tag = "cargo-nextest-${finalAttrs.version}";
-    hash = "sha256-dSQu45aAZoI1l1YjK5f0RkRJxsQbGRaGhCfFsMuSMXc=";
+    hash = "sha256-dhDHhvUkpuq9rPQNEAlNNLhECn74qAPytWpbduqrNDs=";
   };
 
   # FIXME: we don't support dtrace probe generation on macOS until we have a dtrace build: https://github.com/NixOS/nixpkgs/pull/392918
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     EOF
   '';
 
-  cargoHash = "sha256-g9nr7TM7VSXnfewSJ6LGTeLmsgKwey/TcWE/hQOHSIA=";
+  cargoHash = "sha256-RNfnqA4x1/Tb7IAYJtP5NhMiW5SahQ7AKldIIkz8sYs=";
 
   nativeBuildInputs = [ pkg-config ];
 
