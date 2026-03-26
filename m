From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-msrv: add chrjabs as maintainer
Date: Thu, 26 Mar 2026 10:36:40 +0000
Message-ID: <503703.patch.851c3f9c74f8@nixpkgs.nixlore.dev>
In-Reply-To: <503703@nixpkgs.nixlore.dev>
References: <503703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503703/commits/851c3f9c74f8c967a45c4eaeb8b2309c63c1f321
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 648894b9d1ba7b474e215187d04480c2afffbba0)
---
 pkgs/by-name/ca/cargo-msrv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-msrv/package.nix b/pkgs/by-name/ca/cargo-msrv/package.nix
index 6a5f0ac2c861..1a1f54b0d2a7 100644
--- a/pkgs/by-name/ca/cargo-msrv/package.nix
+++ b/pkgs/by-name/ca/cargo-msrv/package.nix
@@ -56,6 +56,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       otavio
       matthiasbeyer
+      chrjabs
     ];
   };
 }
