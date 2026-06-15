From: "daskladas" <xvzrsm@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angle-grinder: 0.19.4 -> 0.19.6
Date: Mon, 15 Jun 2026 19:42:03 +0000
Message-ID: <532066.patch.3c72082c9608@nixpkgs.nixlore.dev>
In-Reply-To: <532066@nixpkgs.nixlore.dev>
References: <532066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532066/commits/3c72082c96087f21089257bba20895e01276c725
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle-grinder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/angle-grinder/package.nix b/pkgs/by-name/an/angle-grinder/package.nix
index c73c81853f80..09bd209626a7 100644
--- a/pkgs/by-name/an/angle-grinder/package.nix
+++ b/pkgs/by-name/an/angle-grinder/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "angle-grinder";
-  version = "0.19.4";
+  version = "0.19.6";
 
   src = fetchFromGitHub {
     owner = "rcoh";
     repo = "angle-grinder";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-1SZho04qJcNi84ZkDmxoVkLx9VJX04QINZQ6ZEoCq+c=";
+    sha256 = "sha256-CkDDX9U3e57fbKA9hwdy1AZ/ZDNpIFe6uvemmc6DcKA=";
   };
 
-  cargoHash = "sha256-B7JFwFzE8ZvbTjCUZ6IEtjavPGkx3Nb9FMSPbNFqiuU=";
+  cargoHash = "sha256-w1+wdvl4wmxOynsg7SmL5lSASd4Cl4OkMJoIBUmuKGY=";
 
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
