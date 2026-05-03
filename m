From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-binstall: 1.18.1 -> 1.19.0
Date: Sun, 03 May 2026 05:19:03 +0000
Message-ID: <516040.patch.764a5ce7153e@nixpkgs.nixlore.dev>
In-Reply-To: <516040@nixpkgs.nixlore.dev>
References: <516040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516040/commits/764a5ce7153ea84f26010a49dfb1f71e83f19eaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-binstall/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index 2475d673e5b0..7e36cb552cfd 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-binstall";
-  version = "1.18.1";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "cargo-bins";
     repo = "cargo-binstall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SOiwme6MIOzro5/85rgEP90odXUUqeTDzn1ZsKDS4Z4=";
+    hash = "sha256-adoyMsamBOFxHNLSlF9G4qJs8ReGLm/vr0rlETAqCWQ=";
   };
 
-  cargoHash = "sha256-UW960ls3O+0CiQHoFvkhieL+t0dG9RJ3zi/Pu37kvbY=";
+  cargoHash = "sha256-btG+kryqeMhKCgIFpw9H58+NOAxyu36WObYhY0nn0pY=";
 
   nativeBuildInputs = [
     pkg-config
