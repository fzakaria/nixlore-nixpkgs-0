From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krill: 0.16.1 -> 0.16.2
Date: Sat, 14 Nov 2026 07:28:30 +0000
Message-ID: <588000.patch.085f12784d29@nixpkgs.nixlore.dev>
In-Reply-To: <588000@nixpkgs.nixlore.dev>
References: <588000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588000/commits/085f12784d29cf48891275eee523ef0706c32c29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krill/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kr/krill/package.nix b/pkgs/by-name/kr/krill/package.nix
index f0079bd12360..13998b91c8f4 100644
--- a/pkgs/by-name/kr/krill/package.nix
+++ b/pkgs/by-name/kr/krill/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "krill";
-  version = "0.16.1";
+  version = "0.16.2";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
