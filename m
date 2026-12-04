From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kirigami-addons: 1.16.1 -> 1.16.2
Date: Fri, 04 Dec 2026 03:25:38 +0000
Message-ID: <597319.patch.1b4ea4f8af98@nixpkgs.nixlore.dev>
In-Reply-To: <597319@nixpkgs.nixlore.dev>
References: <597319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597319/commits/1b4ea4f8af98932c8fe09595ec1d98c430e6891f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kirigami-addons/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/kirigami-addons/default.nix b/pkgs/kde/misc/kirigami-addons/default.nix
index 44d0885dfd1e..f3b87f3c9c81 100644
--- a/pkgs/kde/misc/kirigami-addons/default.nix
+++ b/pkgs/kde/misc/kirigami-addons/default.nix
@@ -10,11 +10,11 @@
 }:
 mkKdeDerivation rec {
   pname = "kirigami-addons";
-  version = "1.16.1";
+  version = "1.16.2";
 
   src = fetchurl {
     url = "mirror://kde/stable/kirigami-addons/kirigami-addons-${version}.tar.xz";
-    hash = "sha256-EksBJnrPYDw6/Z+5WZoz/ueijWV1aJAWPpWTo5MghN0=";
+    hash = "sha256-ceXE3K37c1R0ULrg+L/jaIgyBFqnqE5bkCf+nYEKlnM=";
   };
 
   extraNativeBuildInputs = [ qttools ];
