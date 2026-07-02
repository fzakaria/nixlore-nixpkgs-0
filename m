From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.lambdabot: remove ncfavier as maintainer
Date: Thu, 02 Jul 2026 17:40:55 +0000
Message-ID: <537887.patch.4aeebf57da29@nixpkgs.nixlore.dev>
In-Reply-To: <537887@nixpkgs.nixlore.dev>
References: <537887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537887/commits/4aeebf57da29e8a64f429e096dc7fee7b3fea033
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 7464d7751853..4f666946cf5f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -383,7 +383,6 @@ package-maintainers:
     - Agda
     - agda2hs
     - irc-client
-    - lambdabot
     - shake
   nomeata:
     - cabal-plan-bounds
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 9eecbc933fb9..03c6be9366f7 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -418693,7 +418693,6 @@ self: {
       description = "Lambdabot is a development tool and advanced IRC bot";
       license = "GPL";
       mainProgram = "lambdabot";
-      maintainers = [ lib.maintainers.ncfavier ];
     }
   ) { };
 
