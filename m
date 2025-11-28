From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] userborn: add static test to passthru
Date: Fri, 28 Nov 2025 10:34:54 +0000
Message-ID: <465906.patch.85787ade151d@nixpkgs.nixlore.dev>
In-Reply-To: <465906@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906/commits/85787ade151d850d8582cb7a5f00ab5499b904b4
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/userborn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index 61f4580b7d65..331b44575634 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage rec {
         userborn-mutable-etc
         userborn-immutable-users
         userborn-immutable-etc
+        userborn-static
         ;
     };
   };
