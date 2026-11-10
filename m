From: "Christopher Auer" <15138131+christo-auer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eilmeldung: removed bindgen hook (not needed anymore)
Date: Tue, 10 Nov 2026 07:29:29 +0000
Message-ID: <585967.patch.1baf2281715c@nixpkgs.nixlore.dev>
In-Reply-To: <585967@nixpkgs.nixlore.dev>
References: <585967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585967/commits/1baf2281715cd542f90e5ce50d4423519279d479
X-GitHub-Login: christo-auer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eilmeldung/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index e91adfca64b2..6770fff257e4 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -31,7 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    rustPlatform.bindgenHook
   ];
 
   passthru.updateScript = nix-update-script { };
