From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrest: 14.13 -> 14.14
Date: Tue, 30 Jun 2026 19:14:00 +0000
Message-ID: <537153.patch.1cafcf671b2d@nixpkgs.nixlore.dev>
In-Reply-To: <537153@nixpkgs.nixlore.dev>
References: <537153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537153/commits/1cafcf671b2deea52bfe7aa61843c86cf6dbf8b3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/PostgREST/postgrest/releases/tag/v14.14
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 794aebf34ed9..bb3c87bf42ef 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2534,12 +2534,12 @@ with haskellLib;
         doJailbreak
         # 2022-12-02: Hackage release lags behind actual releases: https://github.com/PostgREST/postgrest/issues/2275
         (overrideSrc rec {
-          version = "14.13";
+          version = "14.14";
           src = pkgs.fetchFromGitHub {
             owner = "PostgREST";
             repo = "postgrest";
             rev = "v${version}";
-            hash = "sha256-F34fAoNBcww9n6MsxYTjuBorOMcFzmo8nEj8rRomcrs=";
+            hash = "sha256-iAyGu0yKXpSg0uFgGvD1UGc35yDMLYQ/fHoRERiKJMU=";
           };
         })
       ];
