From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] haskellPackages.hakyll-filestore: drop obsolete override
Date: Wed, 10 Jun 2026 09:03:01 +0000
Message-ID: <530271.patch.5a13f175d11e@nixpkgs.nixlore.dev>
In-Reply-To: <530271@nixpkgs.nixlore.dev>
References: <530271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530271/commits/5a13f175d11e9ab390e4e96eb43ccb1dd50fb339
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 61fc058fa2c3..d8e1962b7268 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -457,8 +457,6 @@ with haskellLib;
   # Too strict upper bound on hakyll (<4.17)
   # https://gitlab.com/lysxia/hakyll-alectryon/-/work_items/2
   hakyll-alectryon = doJailbreak super.hakyll-alectryon;
-  # https://gitlab.com/aergus/hakyll-filestore/-/work_items/1
-  hakyll-filestore = doJailbreak super.hakyll-filestore;
 
   # 2024-06-23: Hourglass is archived and had its last commit 6 years ago.
   # Patch is needed to add support for time 1.10, which is only used in the tests
