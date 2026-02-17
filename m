From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mhost: move CARGO_* env vars into env for structuredAttrs
Date: Tue, 17 Feb 2026 12:47:04 +0000
Message-ID: <491382.patch.c0f7d81f9ddb@nixpkgs.nixlore.dev>
In-Reply-To: <491382@nixpkgs.nixlore.dev>
References: <491382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491382/commits/c0f7d81f9ddbbfc29d63fab4040fb90ad2585e12
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mh/mhost/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mh/mhost/package.nix b/pkgs/by-name/mh/mhost/package.nix
index ef08dc884b0f..48364f3abca1 100644
--- a/pkgs/by-name/mh/mhost/package.nix
+++ b/pkgs/by-name/mh/mhost/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-08pvkBa2PD7/uko1OOBg6/dCcOM3z9Cp//8mylFCMcE=";
 
-  CARGO_CRATE_NAME = "mhost";
+  env.CARGO_CRATE_NAME = "mhost";
 
   doCheck = false;
 
