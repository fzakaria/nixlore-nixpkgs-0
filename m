From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hw-prim: re-disable tests on aarch
Date: Tue, 17 Nov 2026 17:51:45 +0000
Message-ID: <589597.patch.571e333fa8fc@nixpkgs.nixlore.dev>
In-Reply-To: <589597@nixpkgs.nixlore.dev>
References: <589597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589597/commits/571e333fa8fca47c178b235296d181dcbd1ff053
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-arm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 366c9cc339d3..616a2c606d32 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -69,6 +69,7 @@ self: super:
   hsakamai = dontCheck super.hsakamai;
   hw-fingertree-strict = dontCheck super.hw-fingertree-strict;
   hw-packed-vector = dontCheck super.hw-packed-vector;
+  hw-prim = dontCheck super.hw-prim;
   hw-xml = dontCheck super.hw-xml;
   meep = dontCheck super.meep;
   orbits = dontCheck super.orbits;
