From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] itgmaniaPackages.arrowcloud-theme: unset nix-update-script extraArgs
Date: Sun, 14 Jun 2026 15:01:03 +0000
Message-ID: <531680.patch.7ba7ce38a960@nixpkgs.nixlore.dev>
In-Reply-To: <531680@nixpkgs.nixlore.dev>
References: <531680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531680/commits/7ba7ce38a960ab4663e1b1a98dfc104c3e78b2cd
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix b/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
index fac8fd86d8e5..ef98195f0265 100644
--- a/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
+++ b/pkgs/by-name/it/itgmania/themes/arrowcloud-theme.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     mv * "$out/itgmania/Themes/Arrow Cloud"
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Arrow Cloud's fork of Zmod";
