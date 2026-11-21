From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] haskell.packages.ghc914.glib: jailbreak for containers bound
Date: Sat, 21 Nov 2026 12:31:40 +0000
Message-ID: <591265.patch.0545b46b42ab@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0545b46b42ab009113ef9e75992bdc64df45645b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index a37d13f33b91..ba0e2bd05711 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -184,6 +184,9 @@ with haskellLib;
   # 2026-11-15: base <4.22, containers <0.8
   cabal-plan = doJailbreak super.cabal-plan;
 
+  # 2026-11-15: containers <0.8
+  glib = doJailbreak super.glib;
+
   #
   # Test suite issues
   #
