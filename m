From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] haskellPackages.postgres-websockets: remove obsolete override
Date: Sun, 17 May 2026 14:03:12 +0000
Message-ID: <521260.patch.b3d151a51ab1@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/b3d151a51ab1eac16747ac4e5c56b2668336a2e4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3db95aa5530c..d23139bd8034 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2568,10 +2568,6 @@ with haskellLib;
   # https://github.com/brandonchinn178/tasty-autocollect/issues/54
   tasty-autocollect = dontCheck super.tasty-autocollect;
 
-  # 2026-07-17: jose < 0.13
-  # https://github.com/diogob/postgres-websockets/issues/116
-  postgres-websockets = doJailbreak super.postgres-websockets;
-
   postgrest =
     lib.pipe
       (super.postgrest.overrideScope (
