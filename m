From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edmarketconnector: do not add word "installPhase" to args
Date: Tue, 22 Jul 2025 10:37:27 +0000
Message-ID: <427415.patch.b8c806c701aa@nixpkgs.nixlore.dev>
In-Reply-To: <427415@nixpkgs.nixlore.dev>
References: <427415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427415/commits/b8c806c701aa7b33744a7d12f2cebc210887f9c5
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edmarketconnector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
index 973ff3f43174..7d4b94ab2d11 100644
--- a/pkgs/by-name/ed/edmarketconnector/package.nix
+++ b/pkgs/by-name/ed/edmarketconnector/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "${finalAttrs.src}/io.edcd.EDMarketConnector.desktop" "$out/share/applications/"
 
     makeWrapper ${pythonEnv}/bin/python $out/bin/edmarketconnector \
-      --add-flags "${finalAttrs.src}/EDMarketConnector.py $@"
+      --add-flags "${finalAttrs.src}/EDMarketConnector.py"
 
     runHook postInstallPhase
   '';
