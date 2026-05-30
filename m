From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.bitwise: drop override
Date: Sat, 30 May 2026 10:37:27 +0000
Message-ID: <525905.patch.6ad984ce3df1@nixpkgs.nixlore.dev>
In-Reply-To: <525905@nixpkgs.nixlore.dev>
References: <525905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525905/commits/6ad984ce3df1a6e9d1c7bfc3316e8fb60605961a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in a new revision on the latest hackage bump.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 57c5da73c660..373434be600b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1534,10 +1534,6 @@ with haskellLib;
   # https://github.com/haskell/fgl/issues/119
   fgl = doJailbreak super.fgl;
 
-  # 2026-05-17: allow QuickCheck 2.16
-  # Sent Claude an email on 2026-05-18.
-  bitwise = doJailbreak super.bitwise;
-
   # 2026-05-17: allow QuickCheck 2.16
   # https://github.com/haskell-hvr/lzma/issues/45
   lzma = doJailbreak super.lzma;
