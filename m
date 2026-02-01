From: "bahrom04" <116780481+bahrom04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] e-imzo: remove redundant dot
Date: Sun, 01 Feb 2026 07:40:38 +0000
Message-ID: <485860.patch.5d7a5bc14ee6@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/5d7a5bc14ee6e21027c75fcfa4df30b492761760
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/e-/e-imzo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
index f90dc548ffd0..1c54c0a142bf 100644
--- a/pkgs/by-name/e-/e-imzo/package.nix
+++ b/pkgs/by-name/e-/e-imzo/package.nix
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           pcsclite
         ]
       }" \
-      --add-flags "-Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite.${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" \
+      --add-flags "-Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" \
       --add-flags "-jar $out/lib/e-imzo/E-IMZO.jar"
 
     runHook postInstall
