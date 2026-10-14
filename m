From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami-app-components: 1.1.0 -> 1.1.1
Date: Wed, 14 Oct 2026 06:29:46 +0000
Message-ID: <573909.patch.7e21a43e347c@nixpkgs.nixlore.dev>
In-Reply-To: <573909@nixpkgs.nixlore.dev>
References: <573909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573909/commits/7e21a43e347ca793183ee27f90a5a7cc3b658eb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kirigami-app-components/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/kirigami-app-components/default.nix b/pkgs/kde/misc/kirigami-app-components/default.nix
index a4719a7775bd..8cb1f3577ace 100644
--- a/pkgs/kde/misc/kirigami-app-components/default.nix
+++ b/pkgs/kde/misc/kirigami-app-components/default.nix
@@ -5,11 +5,11 @@
 }:
 mkKdeDerivation rec {
   pname = "kirigami-app-components";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
     url = "mirror://kde/stable/kirigami-app-components/kirigami-app-components-${version}.tar.xz";
-    hash = "sha256-+D+S7Pq4n6i3WGfEfCkfFhnho5cK/DBDezN0qnX2Uw8=";
+    hash = "sha256-9o9NCCkzIT2CuAUhfy+gaQ9R330AIU3bhzgSpgprgws=";
   };
 
   meta.license = with lib.licenses; [
