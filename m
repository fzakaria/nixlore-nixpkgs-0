From: "maxence-lefebvre" <maxence.lfbvr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moon: add maxence-lefebvre as maintainer
Date: Tue, 01 Sep 2026 13:16:46 +0000
Message-ID: <558793.patch.98c1865c1ace@nixpkgs.nixlore.dev>
In-Reply-To: <558793@nixpkgs.nixlore.dev>
References: <558793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558793/commits/98c1865c1ace006bb8f35bf0228159291c47046a
X-GitHub-Login: maxence-lefebvre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index 6ad59470145b..d70cfddda582 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -68,6 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       flemzord
       flupke
+      maxence-lefebvre
     ];
   };
 })
