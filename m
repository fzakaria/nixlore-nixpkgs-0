From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] smc-fuzzer: remove unused swiftPackage argument
Date: Sun, 30 Aug 2026 03:43:46 +0000
Message-ID: <557896.patch.83b68a56b5a5@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/83b68a56b5a5f9c73dafc97c2cbbb3da8400e948
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smc-fuzzer/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sm/smc-fuzzer/package.nix b/pkgs/by-name/sm/smc-fuzzer/package.nix
index 255182141c8d..7a396e506efb 100644
--- a/pkgs/by-name/sm/smc-fuzzer/package.nix
+++ b/pkgs/by-name/sm/smc-fuzzer/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  swiftPackages,
   fetchFromGitHub,
   stdenv,
 }:
