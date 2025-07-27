From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustfinity: remove useFetchCargoVendor usages
Date: Sun, 27 Jul 2025 13:15:58 +0000
Message-ID: <428835.patch.7e805bc0e2e1@nixpkgs.nixlore.dev>
In-Reply-To: <428835@nixpkgs.nixlore.dev>
References: <428835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428835/commits/7e805bc0e2e19d9d0e0f085b78869052a357ebd0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 398b16e16cc688d8ffcf820d1ec50a55da44a108)
---
 pkgs/by-name/ru/rustfinity/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustfinity/package.nix b/pkgs/by-name/ru/rustfinity/package.nix
index 29fa3d875217..e19318429fd6 100644
--- a/pkgs/by-name/ru/rustfinity/package.nix
+++ b/pkgs/by-name/ru/rustfinity/package.nix
@@ -15,7 +15,6 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-yBWhY4Uta/K/Ka5DzhpZUiv0Y3Yfn4dI4ZARpJqTqY8=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-ifVhVFiTO1CVpWo6B9OZXJwuc40IRkSc4ncMXG+5DnE=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
