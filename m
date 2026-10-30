From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami-addons: 1.15.0 -> 1.16.0
Date: Fri, 30 Oct 2026 03:06:33 +0000
Message-ID: <580790.patch.5d245adbbb7a@nixpkgs.nixlore.dev>
In-Reply-To: <580790@nixpkgs.nixlore.dev>
References: <580790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580790/commits/5d245adbbb7ac1ae5844db1ecaacdac6efbebd5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kirigami-addons/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/kirigami-addons/default.nix b/pkgs/kde/misc/kirigami-addons/default.nix
index cabafc7f99b9..da4951541b51 100644
--- a/pkgs/kde/misc/kirigami-addons/default.nix
+++ b/pkgs/kde/misc/kirigami-addons/default.nix
@@ -10,11 +10,11 @@
 }:
 mkKdeDerivation rec {
   pname = "kirigami-addons";
-  version = "1.15.0";
+  version = "1.16.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/kirigami-addons/kirigami-addons-${version}.tar.xz";
-    hash = "sha256-gkNsdYnNqy4u5rLn1as77foEn6fe1UmMAakKBLnNu7M=";
+    hash = "sha256-lJeHuLzIV4PfuUtkmaJVGW9rrzN4+fWl/EgCDP4iLX8=";
   };
 
   extraNativeBuildInputs = [ qttools ];
