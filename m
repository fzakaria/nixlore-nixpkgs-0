From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wl-clipboard-rs: 0.9.3 -> 0.9.4
Date: Mon, 28 Sep 2026 06:56:33 +0000
Message-ID: <567758.patch.ec3953836cfc@nixpkgs.nixlore.dev>
In-Reply-To: <567758@nixpkgs.nixlore.dev>
References: <567758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567758/commits/ec3953836cfc3336269e7c33ecff91c17a16e21a
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/YaLTeR/wl-clipboard-rs/compare/v0.9.3...v0.9.4

Changelog: https://github.com/YaLTeR/wl-clipboard-rs/blob/v0.9.4/CHANGELOG.md
---
 pkgs/by-name/wl/wl-clipboard-rs/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clipboard-rs/package.nix b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
index 7c602a17fec0..e1f2923395df 100644
--- a/pkgs/by-name/wl/wl-clipboard-rs/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
@@ -7,19 +7,18 @@
   wayland,
   withNativeLibs ? false,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wl-clipboard-rs";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "YaLTeR";
     repo = "wl-clipboard-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eUD3XmEiBVMf+bImG6Ah48/96AxFhqTiLjK1gPJFdpw=";
+    hash = "sha256-7eJ4V0Wr71bdH5+Smc2KAaK06i2/YpJtlis+vqwUY5w=";
   };
 
-  cargoHash = "sha256-yTQ4EZ8ae3v0H4C94lV6AVNVSi+XDroKxjjHU4MagGU=";
+  cargoHash = "sha256-NYVtztI5lYlRDNg2eNQyoEn7q43Yybdn2oq+srnVbeY=";
 
   cargoBuildFlags = [
     "--package=wl-clipboard-rs"
