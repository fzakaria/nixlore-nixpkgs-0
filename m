From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-binstall: 1.26.0 -> 1.26.1
Date: Sun, 25 Oct 2026 23:08:38 +0000
Message-ID: <579010.patch.307ef9014b12@nixpkgs.nixlore.dev>
In-Reply-To: <579010@nixpkgs.nixlore.dev>
References: <579010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579010/commits/307ef9014b12e55d702a363e7cfbb57f10cf3e85
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cargo-bins/cargo-binstall/compare/v1.26.0...v1.26.1

Changelog: https://github.com/cargo-bins/cargo-binstall/releases/tag/v1.26.1
---
 pkgs/by-name/ca/cargo-binstall/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index af7818175f57..bdc1f2f4d719 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-binstall";
-  version = "1.26.0";
+  version = "1.26.1";
 
   src = fetchFromGitHub {
     owner = "cargo-bins";
     repo = "cargo-binstall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FEz9SEPtAT24EZdWzJNWvSTsAK/rv6ozMH2CLHwGqrI=";
+    hash = "sha256-ENnpT38IhMIPGkBJRTQ2L5twPK14EvcChBALWHYW+X0=";
   };
 
-  cargoHash = "sha256-rwS29DWB9Ygyq93rLaZQb0Sml4t+B20W3VQjhHve+J8=";
+  cargoHash = "sha256-V38Rcu9I05Iv3CeMErIzOv4U3a5wFAtaNJ6NsVuvP1Y=";
 
   nativeBuildInputs = [
     pkg-config
