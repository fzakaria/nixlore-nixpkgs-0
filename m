From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.2.1 -> 2026.2.2
Date: Tue, 03 Feb 2026 21:32:20 +0000
Message-ID: <486690.patch.fcd4b8f23fb9@nixpkgs.nixlore.dev>
In-Reply-To: <486690@nixpkgs.nixlore.dev>
References: <486690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486690/commits/fcd4b8f23fb9551049d5c15b969584900f922ec8
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 899f1b7cc46d..71a0153176dd 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2026.2.1";
+  version = "2026.2.2";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-7TsSK3mk6tSxvWPNYq8Viyc8x4BYmR/QrqRT/sfetz4=";
+    hash = "sha256-WnOtL2fOc8rkEVUIRuzCfLwZAn9KKQfZt9/vUTT/5C8=";
   };
 
-  cargoHash = "sha256-/gltCohAPGdCpcCvou7HBG0yioiOaGjnIF60FQzkB+s=";
+  cargoHash = "sha256-B4Ze+lOVPRp65KeA4Xhij52vaBvyLGouPTRrHo0n3DY=";
 
   nativeBuildInputs = [
     installShellFiles
