From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] kilo: clean up `badPlatforms`
Date: Wed, 15 Jul 2026 07:56:46 +0000
Message-ID: <542144.patch.dbbca5cff773@nixpkgs.nixlore.dev>
In-Reply-To: <542144@nixpkgs.nixlore.dev>
References: <542144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542144/commits/dbbca5cff773fedf8a5998867c710f5a73e4646c
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilo/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index 0da0230bd7c3..b49d470751de 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -191,8 +191,5 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-darwin"
     ];
-    badPlatforms = [
-      # Broken due to Bun requiring AVX when run via Rosetta 2 on Apple Silicon.
-    ];
   };
 })
