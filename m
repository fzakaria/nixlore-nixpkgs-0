From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ncspot: remove use of fetchCargoVendor
Date: Mon, 14 Jul 2025 23:18:01 +0000
Message-ID: <425239.patch.30ef7449b81b@nixpkgs.nixlore.dev>
In-Reply-To: <425239@nixpkgs.nixlore.dev>
References: <425239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425239/commits/30ef7449b81bd007cb0dfb6ed9f0cd1ba0ffdbe0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da8158dbd772e4e7dda1c6eeef1cfc6159e58f11)
---
 pkgs/by-name/nc/ncspot/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index 9f716216aba4..565e51530f08 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-4zeBTi1WBy9tXowsehUo4qou6bhznWPeCXFg+R3akho=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-c16qw2khbMXTA8IbYQnMKqivO63DwyAWKfV2P1aD7dU=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional withClipboard python3;
