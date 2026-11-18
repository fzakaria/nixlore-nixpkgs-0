From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.ktextaddons: 2.2.0 -> 2.3.0
Date: Wed, 18 Nov 2026 14:40:28 +0000
Message-ID: <589940.patch.770831fd69a4@nixpkgs.nixlore.dev>
In-Reply-To: <589940@nixpkgs.nixlore.dev>
References: <589940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589940/commits/770831fd69a40ad584f3f77e2d31cb62949418f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/ktextaddons/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/ktextaddons/default.nix b/pkgs/kde/misc/ktextaddons/default.nix
index 074e223d9021..d421ed161221 100644
--- a/pkgs/kde/misc/ktextaddons/default.nix
+++ b/pkgs/kde/misc/ktextaddons/default.nix
@@ -8,11 +8,11 @@
 }:
 mkKdeDerivation rec {
   pname = "ktextaddons";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/ktextaddons/ktextaddons-${version}.tar.xz";
-    hash = "sha256-JrePq4LOdvoZ2NKkd1djHSHcrdtoFEQrbdKFPmXNWoE=";
+    hash = "sha256-26YMWHLmsxl7TjQnypUumvfQcX/2UDrFLCp1Yv9ivDQ=";
   };
 
   extraBuildInputs = [
