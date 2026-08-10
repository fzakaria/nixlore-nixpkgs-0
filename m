From: "plrigaux" <491172+plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sysd-manager: init at 2.20.10
Date: Mon, 10 Aug 2026 00:03:07 +0000
Message-ID: <550950.patch.7f68c191d548@nixpkgs.nixlore.dev>
In-Reply-To: <550950@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950/commits/7f68c191d5489326be115ef026a0f7814841d3bd
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sysd-manager: init at 2.20.10

sysd-manager: init at 2.20.10
---
 pkgs/by-name/sy/sysd-manager/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
index e527ce3c0241..6ba4962c423e 100644
--- a/pkgs/by-name/sy/sysd-manager/package.nix
+++ b/pkgs/by-name/sy/sysd-manager/package.nix
@@ -11,7 +11,6 @@
   gsettings-desktop-schemas,
   fetchFromGitHub,
   wrapGAppsHook4,
-  gnused,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-FkqWQ66QdUCo9eXtfwxP5IRB5elZn1F0GtED67fvnyA=";
   };
 
-  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
+  cargoHash = "sha256-EJ64ZGPmQM+Gs5O4WkUMJmT8zDRyF4ZjzXGi1Jw+ovA=";
 
   nativeBuildInputs = [
     pkg-config
