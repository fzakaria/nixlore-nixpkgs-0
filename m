From: "bahrom04" <116780481+bahrom04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] e-imzo: remove redundant dot
Date: Fri, 09 Jan 2026 13:35:48 +0000
Message-ID: <478414.patch.16d99b39c8b4@nixpkgs.nixlore.dev>
In-Reply-To: <478414@nixpkgs.nixlore.dev>
References: <478414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478414/commits/16d99b39c8b406c2156899756d1fdbc38da3420e
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/e-/e-imzo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
index 2366700e2468..0f076001478b 100644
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
