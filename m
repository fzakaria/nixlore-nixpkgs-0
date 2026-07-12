From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] tokenspeed-triton-llvm: clean up `badPlatforms`
Date: Sun, 12 Jul 2026 19:26:45 +0000
Message-ID: <541156.patch.cea0306b62fd@nixpkgs.nixlore.dev>
In-Reply-To: <541156@nixpkgs.nixlore.dev>
References: <541156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541156/commits/cea0306b62fde7b7e28ac0d8c32bfb1a0c895522
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokenspeed-triton-llvm/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix b/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
index 9e1c5874d2ae..568542fccfe3 100644
--- a/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
+++ b/pkgs/by-name/to/tokenspeed-triton-llvm/package.nix
@@ -78,8 +78,5 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     maintainers = with lib.maintainers; [ prince213 ];
     platforms = with lib.platforms; aarch64 ++ x86;
-    badPlatforms = [
-      # clang++: error: clang frontend command failed with exit code 139
-    ];
   };
 })
