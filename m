From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] haskellPackages.cassava: allow quickcheck-instances >= 0.4
Date: Sat, 21 Nov 2026 12:32:08 +0000
Message-ID: <591265.patch.d904f41d16fa@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/d904f41d16fa9760b7940313812d03b1f73e05a4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2fe12a388f9b..a6619c9cd8cb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1701,6 +1701,10 @@ with haskellLib;
   # https://github.com/nikita-volkov/text-builder/issues/6
   text-builder = doJailbreak super.text-builder;
 
+  # Allow quickcheck-instances >= 0.4
+  # https://github.com/haskell-hvr/cassava/issues/252
+  cassava = doJailbreak super.cassava;
+
   # 2026-06-29: allow doctest 0.25
   # https://github.com/sellout/yaya/issues/91
   yaya = doJailbreak super.yaya;
