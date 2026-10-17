From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefly-iii: fix missing translations on v3 ui
Date: Sat, 17 Oct 2026 16:44:04 +0000
Message-ID: <575327.patch.f84fd2bb7757@nixpkgs.nixlore.dev>
In-Reply-To: <575327@nixpkgs.nixlore.dev>
References: <575327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575327/commits/f84fd2bb77578867fc30c95cc18ae6e9d2a6dcc0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6bbcc0247280cd6080e2eaad9705a9942ab3a294)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 54a4e01de59a..4fd5e6a683b0 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -82,6 +82,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     # Copy language files from release tarball (contains all translations)
     cp -r ${finalAttrs.passthru.releaseTarball}/resources/lang/* $out/resources/lang/
+    cp -r ${finalAttrs.passthru.releaseTarball}/public/v3/i18n/* $out/public/v3/i18n/
 
     rm -R $out/share $out/storage $out/bootstrap/cache $out/node_modules
     ln -s ${dataDir}/storage $out/storage
