From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] ne: fix homepage
Date: Sat, 26 Sep 2026 10:22:09 +0000
Message-ID: <567134.patch.175461cb6c1d@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/175461cb6c1d2e3bff3b29f11536940538ea4e8a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/ne/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/ne/package.nix b/pkgs/by-name/ne/ne/package.nix
index fe98c81a2018..1e66a2085226 100644
--- a/pkgs/by-name/ne/ne/package.nix
+++ b/pkgs/by-name/ne/ne/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Nice editor";
-    homepage = "https://ne.di.unimi.it/";
+    homepage = "https://github.com/vigna/ne";
     changelog = "https://github.com/vigna/ne/releases/tag/${finalAttrs.version}";
     downloadPage = "https://github.com/vigna/ne";
     longDescription = ''
