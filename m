From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtz: use system aws-lc
Date: Sun, 08 Nov 2026 00:14:06 +0000
Message-ID: <584764.patch.7aa27c9aee1b@nixpkgs.nixlore.dev>
In-Reply-To: <584764@nixpkgs.nixlore.dev>
References: <584764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584764/commits/7aa27c9aee1bde0d2f55b9bbc2f2a112581fe1ac
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rt/rtz/package.nix b/pkgs/by-name/rt/rtz/package.nix
index df831ae05da9..4c706b3a9d98 100644
--- a/pkgs/by-name/rt/rtz/package.nix
+++ b/pkgs/by-name/rt/rtz/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   bzip2,
   openssl,
+  aws-lc,
   zstd,
 }:
 
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     bzip2
     openssl
+    aws-lc
     zstd
   ];
 
