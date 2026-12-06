From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sslmate: use JSON::PP from perl
Date: Sun, 06 Dec 2026 20:11:28 +0000
Message-ID: <598439.patch.b3ac7254ae2f@nixpkgs.nixlore.dev>
In-Reply-To: <598439@nixpkgs.nixlore.dev>
References: <598439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598439/commits/b3ac7254ae2fba1a5ee9895a1954ab2f5ac56c69
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslmate/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ss/sslmate/package.nix b/pkgs/by-name/ss/sslmate/package.nix
index 2d20853d8cc6..b08773dcf7cf 100644
--- a/pkgs/by-name/ss/sslmate/package.nix
+++ b/pkgs/by-name/ss/sslmate/package.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
         with perlPackages;
         makePerlPath [
           URI
-          JSONPP
           TermReadKey
         ]
       }" \
