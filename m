From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.os-string_2_0_10: drop obsolete jailbreak
Date: Thu, 28 May 2026 10:13:25 +0000
Message-ID: <525157.patch.df2259de347e@nixpkgs.nixlore.dev>
In-Reply-To: <525157@nixpkgs.nixlore.dev>
References: <525157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525157/commits/df2259de347e1294481299af26c59af21e962e3b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 721bc0c46270..2dca80fcd1cd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1550,10 +1550,6 @@ with haskellLib;
   # https://github.com/haskellari/binary-instances/pull/34/changes#r3257818178
   binary-instances = doJailbreak super.binary-instances;
 
-  # 2026-05-18: allow QuickCheck 2.16
-  # https://github.com/haskell/os-string/pull/42
-  os-string_2_0_10 = doJailbreak super.os-string_2_0_10;
-
   # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet
   # https://github.com/typeclasses/chell/issues/5
   system-filepath = dontCheck super.system-filepath;
