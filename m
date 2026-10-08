From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] rust-federation-tester: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:10 +0000
Message-ID: <571730.patch.fbc2a0816a2b@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/fbc2a0816a2b3d5c1c807157a7a3659bc5cf5626
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-federation-tester/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-federation-tester/package.nix b/pkgs/by-name/ru/rust-federation-tester/package.nix
index d56faf639fd9..d3adc81b3748 100644
--- a/pkgs/by-name/ru/rust-federation-tester/package.nix
+++ b/pkgs/by-name/ru/rust-federation-tester/package.nix
@@ -18,7 +18,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   cargoHash = "sha256-nTcE8eqQO0CFdeH0jjT6m1fd4qhG7e/CDpdZHkBq9f8=";
   cargoTestFlags = finalAttrs.cargoBuildFlags;
