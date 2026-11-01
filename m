From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] jp2a: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:41 +0000
Message-ID: <581958.patch.a24867c10a37@nixpkgs.nixlore.dev>
In-Reply-To: <581958@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958/commits/a24867c10a377e0a08148941fd2cb976d5330522
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jp2a/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/jp/jp2a/package.nix b/pkgs/by-name/jp/jp2a/package.nix
index 04f37b977642..294e7c76455b 100644
--- a/pkgs/by-name/jp/jp2a/package.nix
+++ b/pkgs/by-name/jp/jp2a/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/Talinx/jp2a";
     description = "Small utility that converts JPG images to ASCII";
     changelog = "https://github.com/Talinx/jp2a/releases/tag/${finalAttrs.src.tag}";
