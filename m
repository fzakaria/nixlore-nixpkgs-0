From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] boringssl: fix license
Date: Mon, 20 Oct 2025 15:44:42 +0000
Message-ID: <453894.patch.100a68833639@nixpkgs.nixlore.dev>
In-Reply-To: <453894@nixpkgs.nixlore.dev>
References: <453894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453894/commits/100a688336398a0e59c08655942b7d1c218f95bf
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BoringSSL has been relicensed to Apache 2.0 as of February 2025
---
 pkgs/by-name/bo/boringssl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 54c2c9507013..ec0d2186b3c4 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -90,7 +90,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://boringssl.googlesource.com";
     maintainers = [ lib.maintainers.thoughtpolice ];
     license = with lib.licenses; [
-      openssl
+      asl20
       isc
       mit
       bsd3
