From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] haskellPackages.*: drop peti as maintainer
Date: Sun, 17 May 2026 14:03:28 +0000
Message-ID: <521260.patch.fc0af5e28b7d@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/fc0af5e28b7d7ece793739626f659d3937d2794b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../configuration-hackage2nix/main.yaml           | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index b0d954e546a3..b223eb49440c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -321,21 +321,6 @@ package-maintainers:
     - agda2hs
     - irc-client
     - shake
-  peti:
-    - cabal2spec
-    - funcmp
-    - git-annex
-    - hledger-interest
-    - hopenssl
-    - hsdns
-    - hsemail
-    - hsyslog
-    - logging-facade-syslog
-    - nix-paths
-    - structured-haskell-mode
-    - titlecase
-    - xmonad
-    - xmonad-contrib
   phijor:
     - cornelis
   psibi:
