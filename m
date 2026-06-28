From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.rerefined: allow QuickCheck 2.16
Date: Sun, 28 Jun 2026 21:58:13 +0000
Message-ID: <536459.patch.8833922b3e38@nixpkgs.nixlore.dev>
In-Reply-To: <536459@nixpkgs.nixlore.dev>
References: <536459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536459/commits/8833922b3e381438c8946887b2358a3ff1d2b0db
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c24e8c700425..ed6babcaba5a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1521,6 +1521,10 @@ with haskellLib;
   # https://github.com/Gabriella439/Haskell-Nix-Derivation-Library/issues/30
   nix-derivation = doJailbreak super.nix-derivation;
 
+  # 2026-06-28: allow QuickCheck 2.16
+  # https://github.com/raehik/rerefined/issues/2
+  rerefined = doJailbreak super.rerefined;
+
   # 2026-05-17: allow QuickCheck 2.16
   # https://github.com/haskell-hvr/uuid/issues/101
   uuid = doJailbreak super.uuid;
