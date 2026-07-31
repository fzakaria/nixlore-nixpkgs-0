From: "Taimoor Zaeem" <taimoorzaeem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgrest: 14.15 -> 14.16
Date: Fri, 31 Jul 2026 10:42:06 +0000
Message-ID: <547710.patch.2beb74cc5511@nixpkgs.nixlore.dev>
In-Reply-To: <547710@nixpkgs.nixlore.dev>
References: <547710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547710/commits/2beb74cc5511da1be873b7947e100493d3aa8190
X-GitHub-Login: taimoorzaeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/PostgREST/postgrest/releases/tag/v14.16
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 30c7a6d49829..b6a4f399ac37 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2545,12 +2545,12 @@ with haskellLib;
         doJailbreak
         # 2022-12-02: Hackage release lags behind actual releases: https://github.com/PostgREST/postgrest/issues/2275
         (overrideSrc rec {
-          version = "14.15";
+          version = "14.16";
           src = pkgs.fetchFromGitHub {
             owner = "PostgREST";
             repo = "postgrest";
             rev = "v${version}";
-            hash = "sha256-6V2qZv7dAkhsddIF9gw/zFwk4x2VprLxmQyNEmGxLIs=";
+            hash = "sha256-lIUXBBFrnMN5IIW2cAzaE4WlXPmdiQmpBcYklxS3rI4=";
           };
         })
       ];
