From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boringssl: remove maintainer thoughtpolice
Date: Sat, 24 Oct 2026 15:05:55 +0000
Message-ID: <578348.patch.7c6c5087c996@nixpkgs.nixlore.dev>
In-Reply-To: <578348@nixpkgs.nixlore.dev>
References: <578348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578348/commits/7c6c5087c9969551f11978171c1355438f0db4b6
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boringssl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index cc8fc10938dc..501c428aeae1 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "bssl";
     homepage = "https://boringssl.googlesource.com";
     maintainers = with lib.maintainers; [
-      thoughtpolice
       niklaskorz
     ];
     license = with lib.licenses; [
