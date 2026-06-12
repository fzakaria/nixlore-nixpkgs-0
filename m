From: "Taimoor Zaeem" <taimoorzaeem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrest: 14.12 -> 14.13
Date: Fri, 12 Jun 2026 08:25:22 +0000
Message-ID: <530981.patch.bc1fa5c8638c@nixpkgs.nixlore.dev>
In-Reply-To: <530981@nixpkgs.nixlore.dev>
References: <530981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530981/commits/bc1fa5c8638c255cb783d1f0e915c5e3b1859e69
X-GitHub-Login: taimoorzaeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/PostgREST/postgrest/releases/tag/v14.13
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 460cdc6dad5e..a00cc0cdb399 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2530,12 +2530,12 @@ with haskellLib;
         doJailbreak
         # 2022-12-02: Hackage release lags behind actual releases: https://github.com/PostgREST/postgrest/issues/2275
         (overrideSrc rec {
-          version = "14.12";
+          version = "14.13";
           src = pkgs.fetchFromGitHub {
             owner = "PostgREST";
             repo = "postgrest";
             rev = "v${version}";
-            hash = "sha256-9Y14sDjHf51qv78DGIrcoU1S/nSHOhc6lGM9wRlegMs=";
+            hash = "sha256-F34fAoNBcww9n6MsxYTjuBorOMcFzmo8nEj8rRomcrs=";
           };
         })
       ];
