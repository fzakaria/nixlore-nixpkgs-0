From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/51] haskellPackages.lzma: allow QuickCheck 2.16
Date: Sun, 24 May 2026 16:55:41 +0000
Message-ID: <523682.patch.8960ba374742@nixpkgs.nixlore.dev>
In-Reply-To: <523682@nixpkgs.nixlore.dev>
References: <523682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523682/commits/8960ba37474273d8eae4ed13605904fba31dfa08
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 486a50737b33..38bd33f5094e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1544,6 +1544,10 @@ with haskellLib;
   # Sent Claude an email on 2026-05-18.
   bitwise = doJailbreak super.bitwise;
 
+  # 2026-05-17: allow QuickCheck 2.16
+  # https://github.com/haskell-hvr/lzma/issues/45
+  lzma = doJailbreak super.lzma;
+
   # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet
   # https://github.com/typeclasses/chell/issues/5
   system-filepath = dontCheck super.system-filepath;
