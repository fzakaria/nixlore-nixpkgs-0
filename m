From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallet-engine: 0.0.7-unstable-2026-10-02 -> 0.0.7
Date: Thu, 29 Oct 2026 05:27:58 +0000
Message-ID: <580389.patch.fa455aea11a6@nixpkgs.nixlore.dev>
In-Reply-To: <580389@nixpkgs.nixlore.dev>
References: <580389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580389/commits/fa455aea11a6afd09bd299cf54da2f1757ec3996
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallet-engine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wallet-engine/package.nix b/pkgs/by-name/wa/wallet-engine/package.nix
index 79102c6c129d..c51dddc31b5c 100644
--- a/pkgs/by-name/wa/wallet-engine/package.nix
+++ b/pkgs/by-name/wa/wallet-engine/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wallet-engine";
-  version = "0.0.7-unstable-2026-10-02";
+  version = "0.0.7";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
