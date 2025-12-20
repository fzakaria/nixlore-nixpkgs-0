From: "Jonathan Binette" <binettexyz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: Fix wrong hash value
Date: Sat, 20 Dec 2025 17:29:16 +0000
Message-ID: <472760.patch.04fd13c64b47@nixpkgs.nixlore.dev>
In-Reply-To: <472760@nixpkgs.nixlore.dev>
References: <472760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472760/commits/04fd13c64b47a5354ae63f23e4c23f68993fc64f
X-GitHub-Login: binettexyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index d981426e754a..d9c3654d7058 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-i1IsxT+pjkKbJjHwnMcyb12nxe21mwvnoRGHMabMETY=";
+    hash = "sha256-LkiL/8W9MKpmJxtK+s5JvqhOza0BLap1SsaDvbLYR0c=";
   };
 
   nativeBuildInputs = [
