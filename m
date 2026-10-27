From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dix: 2.2.0 -> 3.0.0
Date: Tue, 27 Oct 2026 03:41:08 +0000
Message-ID: <579504.patch.c99fa4969731@nixpkgs.nixlore.dev>
In-Reply-To: <579504@nixpkgs.nixlore.dev>
References: <579504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579504/commits/c99fa4969731fc1f25cc9c739c712cbd802523a8
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/manic-systems/dix/compare/v2.2.0...v3.0.0

Changelog: https://github.com/manic-systems/dix/releases/tag/v3.0.0
---
 pkgs/by-name/di/dix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
index 2cf2b0e23c39..8329c9831865 100644
--- a/pkgs/by-name/di/dix/package.nix
+++ b/pkgs/by-name/di/dix/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dix";
-  version = "2.2.0";
+  version = "3.0.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "manic-systems";
     repo = "dix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U7zKSFQsmAkG4Um0DxgkgsGKh+/MqT1H3llUVd/i8UE=";
+    hash = "sha256-h2InUYEbQsy8Kool/91/V2ykomtDm9yL3YIAdct7U5g=";
   };
 
-  cargoHash = "sha256-m2jRDMjZTJHKbe0Ep76SFT3tV1xytThvaRAt6A0CF3A=";
+  cargoHash = "sha256-3pmaoFKW8TW19S7HSr0fvd5s0xxt05zidvL9I0hvPEU=";
 
   buildInputs = [ sqlite ];
 
