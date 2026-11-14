From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] haskellPackages.strict: allow QuickCheck >= 2.17
Date: Sat, 14 Nov 2026 13:26:23 +0000
Message-ID: <588173.patch.2cfc3df146b3@nixpkgs.nixlore.dev>
In-Reply-To: <588173@nixpkgs.nixlore.dev>
References: <588173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588173/commits/2cfc3df146b30a56989c37e199854d10219a0f11
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c942d97746e0..42e092b69577 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2889,6 +2889,8 @@ with haskellLib;
   # Allow QuickCheck >= 2.17
   # https://github.com/pcapriotti/optparse-applicative/issues/530
   optparse-applicative = doJailbreak super.optparse-applicative;
+  # https://github.com/haskellari/strict/issues/52
+  strict = doJailbreak super.strict;
 
   # Tests require docker
   testcontainers = dontCheck super.testcontainers;
