From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] krill: 0.16.1 -> 0.16.2
Date: Sun, 15 Nov 2026 06:44:32 +0000
Message-ID: <588487.patch.e5ddc2a9e6b7@nixpkgs.nixlore.dev>
In-Reply-To: <588487@nixpkgs.nixlore.dev>
References: <588487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588487/commits/e5ddc2a9e6b73a54509ad9f31b80b31080bc278f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 085f12784d29cf48891275eee523ef0706c32c29)
---
 pkgs/by-name/kr/krill/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kr/krill/package.nix b/pkgs/by-name/kr/krill/package.nix
index 6a398edb8127..9c59f001cb13 100644
--- a/pkgs/by-name/kr/krill/package.nix
+++ b/pkgs/by-name/kr/krill/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "krill";
-  version = "0.16.1";
+  version = "0.16.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "NLnetLabs";
     repo = "krill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iNDZAMQPsK1+agQDv0TLyPqwt9zoi/Oi1c+BkZGppXs=";
+    hash = "sha256-AID76tOLyn43wVEMXtuaZ1mNJfJWgRSbA5bt1AFAfxI=";
   };
 
-  cargoHash = "sha256-pf5Bu4XGpbnTeRjD03d5/UDejhlGF85I3wChwM4YhmM=";
+  cargoHash = "sha256-LkJdB6Xlx+MVajY3zbXdOgKA1aANmAC+FcW9tE8CAl8=";
 
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
