From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cosmic-viewer: remove bingenHook from nativeBuildInputs
Date: Thu, 03 Dec 2026 15:20:54 +0000
Message-ID: <597085.patch.9a469dcf6f30@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085/commits/9a469dcf6f30ddaaf0d833cd9ea55400758bea9e
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-viewer/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-viewer/package.nix b/pkgs/by-name/co/cosmic-viewer/package.nix
index 241cc420432d..50f2d1fe6e44 100644
--- a/pkgs/by-name/co/cosmic-viewer/package.nix
+++ b/pkgs/by-name/co/cosmic-viewer/package.nix
@@ -31,7 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     just
     cmake
     libcosmicAppHook
-    rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86 [
     nasm
