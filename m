From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] top-level/release-haskell.nix: test ghc-exactprint for more versions
Date: Thu, 13 Aug 2026 10:04:08 +0000
Message-ID: <552232.patch.877e5290def7@nixpkgs.nixlore.dev>
In-Reply-To: <552232@nixpkgs.nixlore.dev>
References: <552232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552232/commits/877e5290def72e602336ee839200522c9ca8f62d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this package has nontrivial overrides for many versions, it's
probably good to add an explicit job.
---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 3613f3045027..9e57f003d332 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -559,6 +559,7 @@ let
       language-nix = released;
       nix-paths = released;
       titlecase = released;
+      ghc-exactprint = released;
       ghc-lib = released;
       ghc-lib-parser = released;
       ghc-lib-parser-ex = released;
