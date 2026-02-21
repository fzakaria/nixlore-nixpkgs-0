From: "ismay" <263015513+ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chore(kara): remove unnecessary install phase
Date: Sat, 21 Feb 2026 15:23:12 +0000
Message-ID: <492805.patch.068ca9c2d20d@nixpkgs.nixlore.dev>
In-Reply-To: <492805@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805/commits/068ca9c2d20d53f66bf17a7b78a1cc8af642bddd
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kara/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
index cf1b1561c290..94409edb3ca1 100644
--- a/pkgs/by-name/ka/kara/package.nix
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -39,12 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DKDE_INSTALL_USE_QT_SYS_PATHS=OFF"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    cmake --install .
-    runHook postInstall
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
