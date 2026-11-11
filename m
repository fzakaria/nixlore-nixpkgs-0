From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-sdk-crypto-nodejs: 0.6.6 -> 0.7.0
Date: Wed, 11 Nov 2026 20:32:59 +0000
Message-ID: <586895.patch.f1b899c5c9cc@nixpkgs.nixlore.dev>
In-Reply-To: <586895@nixpkgs.nixlore.dev>
References: <586895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586895/commits/f1b899c5c9ccb301c39b1b10bc5e81b822ba2920
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-rust-sdk-crypto-nodejs/releases/tag/v0.7.0
---
 pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix b/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix
index 983bc5683a82..d7ad9294972f 100644
--- a/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix
+++ b/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix
@@ -14,18 +14,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matrix-sdk-crypto-nodejs";
-  version = "0.6.6";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "matrix-rust-sdk-crypto-nodejs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-itTtLOLkqhcEQDmeVbYVokbTZw0xxdEi4BblIzY0iVY=";
+    hash = "sha256-942DqzcV5dT43LHB7ievB8j57hFWOm5eFQpzLapomM4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-sFN2V+Du7ZsN992E6btI0R5iGO9835+0z+Uxw4VzvoM=";
+    hash = "sha256-2Jr/aSodaT/0UWJEeaz2xrH4Vodw0ZvVk4e/SpVKyHA=";
   };
 
   nativeBuildInputs = [
