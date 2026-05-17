From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] haskellPackages.fgl: allow QuickCheck 2.16
Date: Sun, 17 May 2026 12:36:20 +0000
Message-ID: <521243.patch.449e33902d6e@nixpkgs.nixlore.dev>
In-Reply-To: <521243@nixpkgs.nixlore.dev>
References: <521243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521243/commits/449e33902d6e869cb30ff900aa56a279340bb835
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 878222f282d5..8237bf55dcf3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1536,6 +1536,10 @@ with haskellLib;
   # https://github.com/haskell-hvr/uuid/issues/101
   uuid = doJailbreak super.uuid;
 
+  # 2026-05-17: allow QuickCheck 2.16
+  # https://github.com/haskell/fgl/issues/119
+  fgl = doJailbreak super.fgl;
+
   # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet
   # https://github.com/typeclasses/chell/issues/5
   system-filepath = dontCheck super.system-filepath;
