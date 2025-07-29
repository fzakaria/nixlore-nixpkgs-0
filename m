From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tokei: add defelo as maintainer
Date: Tue, 29 Jul 2025 17:01:49 +0000
Message-ID: <429408.patch.350b3744876f@nixpkgs.nixlore.dev>
In-Reply-To: <429408@nixpkgs.nixlore.dev>
References: <429408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429408/commits/350b3744876fa15d5390dcfcebd144a231692b4f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d29618c87379d75ade9d62e7c111a1d2b76e5510)
---
 pkgs/by-name/to/tokei/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index e98d62f1f44f..9cd87b16ac26 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20 # or
       mit
     ];
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "tokei";
   };
 })
