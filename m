From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] stardust-xr-server: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:23 +0000
Message-ID: <571730.patch.f58ef3a822bc@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/f58ef3a822bc338fe81685b607597547233e83b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-server/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index 9c7f10c922ae..9490b012cc30 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -39,7 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-5HQkrkupBohmopGJh9t3JndVTU6cjbW0LgtBPb+YAr0=";
 
   __structuredAttrs = true;
-  strictDeps = true;
   nativeBuildInputs = [
     pkg-config
   ];
