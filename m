From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ppsspp: add meta.changelog
Date: Thu, 10 Dec 2026 00:00:38 +0000
Message-ID: <600103.patch.a106c894e675@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/a106c894e675c87a3417064e9167512e44f3f4d5
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index c27469a58304..f69ec917b5da 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://www.ppsspp.org/";
+    changelog = "https://www.ppsspp.org/news/release-${finalAttrs.version}/";
     description = "HLE Playstation Portable emulator, written in C++";
     longDescription = ''
       PPSSPP is a PSP emulator, which means that it can run games and other
