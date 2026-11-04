From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.botan-bindings: drop redundant version pin
Date: Wed, 04 Nov 2026 01:31:44 +0000
Message-ID: <582945.patch.4833291debc9@nixpkgs.nixlore.dev>
In-Reply-To: <582945@nixpkgs.nixlore.dev>
References: <582945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582945/commits/4833291debc9e4dcc8cefba95df24dae35833a45
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6f836de99772..a408497c36ab 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3219,14 +3219,6 @@ with haskellLib;
     revision = null;
     editedCabalFile = null;
   } (warnAfterVersion "0.2.0.1" super.botan-low);
-
-  # 2026-05-10: Remove again, when hackage bump is recent enough
-  botan-bindings = overrideCabal {
-    version = "0.3.0.0";
-    sha256 = "sha256-tsarIc3LcUKPgSWZ+xcGPWGO2f9OF6SWHB6nmX/vJYw=";
-    revision = null;
-    editedCabalFile = null;
-  } (warnAfterVersion "0.3.0.0" super.botan-bindings);
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
