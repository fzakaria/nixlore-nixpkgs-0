From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-texlab: 0-unstable-2026-10-14 -> 0-unstable-2026-12-05
Date: Wed, 09 Dec 2026 06:50:15 +0000
Message-ID: <599712.patch.e7d59aa793f8@nixpkgs.nixlore.dev>
In-Reply-To: <599712@nixpkgs.nixlore.dev>
References: <599712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599712/commits/e7d59aa793f884c2b9f4229637b2fa0df3f6e68a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-texlab/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-texlab/package.nix b/pkgs/by-name/co/coc-texlab/package.nix
index f09b70512b11..80afd13353a1 100644
--- a/pkgs/by-name/co/coc-texlab/package.nix
+++ b/pkgs/by-name/co/coc-texlab/package.nix
@@ -36,18 +36,18 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-texlab";
-  version = "0-unstable-2026-10-14";
+  version = "0-unstable-2026-12-05";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-texlab";
-    rev = "6a504ad8a7ee16e49b3a3073f3c6d845e0d69546";
-    hash = "sha256-BIZ+7KiHv44VoTcVhxUrzO/FIrdYzLceV0eNgjq5Xr8=";
+    rev = "92ee4bff19ac466f7352a4feaf7a89059e0334b4";
+    hash = "sha256-JBGm+PPHJXQX10VQK24WWTdrWdVOOVFs7WcQ7wWFJwU=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-T8AkY+NfKgJ6kQGJtWBIzrqud8gYhESlvOiCSTdOScI=";
+    hash = "sha256-+guS/lyzlj3PeD+LjwfEelElQdzKWejuN0+If3O4r6k=";
   };
 
   nativeBuildInputs = [
