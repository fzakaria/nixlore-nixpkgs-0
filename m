From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] haskell.packages.ghc914.pango: jailbreak for containers bound
Date: Sun, 15 Nov 2026 12:06:16 +0000
Message-ID: <588569.patch.6e23a97dc301@nixpkgs.nixlore.dev>
In-Reply-To: <588569@nixpkgs.nixlore.dev>
References: <588569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588569/commits/6e23a97dc30166310d33a0d1dd2fb2d459387fce
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index ba022954fd2d..c69fcac848df 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -223,6 +223,9 @@ with haskellLib;
   # 2026-11-15: containers <0.8
   glib = doJailbreak super.glib;
 
+  # 2026-11-15: containers <0.8
+  pango = doJailbreak super.pango;
+
   #
   # Test suite issues
   #
