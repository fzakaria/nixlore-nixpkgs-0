From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskellPackages.postgres-websockets: update jailbreak
Date: Fri, 17 Jul 2026 20:40:41 +0000
Message-ID: <543047.patch.5865c4be2c1f@nixpkgs.nixlore.dev>
In-Reply-To: <543047@nixpkgs.nixlore.dev>
References: <543047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543047/commits/5865c4be2c1fa250633ca923f91db51bc2d18109
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e51c616b5cf4..917687250e28 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2533,8 +2533,8 @@ with haskellLib;
   # https://github.com/brandonchinn178/tasty-autocollect/issues/54
   tasty-autocollect = dontCheck super.tasty-autocollect;
 
-  # 2026-06-17: wai-app-static >=3.1.7.1 && <3.2
-  # https://github.com/diogob/postgres-websockets/issues/115
+  # 2026-07-17: jose < 0.13
+  # https://github.com/diogob/postgres-websockets/issues/116
   postgres-websockets = doJailbreak super.postgres-websockets;
 
   postgrest =
