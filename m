From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-typify: 0.8.0 -> 0.10.2
Date: Thu, 26 Nov 2026 04:43:56 +0000
Message-ID: <593435.patch.c1a2271068c6@nixpkgs.nixlore.dev>
In-Reply-To: <593435@nixpkgs.nixlore.dev>
References: <593435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593435/commits/c1a2271068c6c86d23268378afcc7f600eb04802
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-typify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
index f6bf24a97447..e46ddfabd2c7 100644
--- a/pkgs/by-name/ca/cargo-typify/package.nix
+++ b/pkgs/by-name/ca/cargo-typify/package.nix
@@ -11,16 +11,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cargo-typify";
-  version = "0.8.0";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
     repo = "typify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FqTl2eTp2IgL+ADiHvn9SYEVksvSQ6xO4tHzvfDrNWY=";
+    hash = "sha256-9acXyFXlTktL1BfrpqKvtw3DbwFjCh62HdniWff+ssU=";
   };
 
-  cargoHash = "sha256-PWi8o+hgE/TKAsVqwbhurfsFdc2BOWD8C4VcjKeCCZY=";
+  cargoHash = "sha256-fIF3bbw7TOUAroTzhA/3qH4hfgiiPdW9Mk1Bucm/M3o=";
 
   nativeBuildInputs = [
     rustfmt
