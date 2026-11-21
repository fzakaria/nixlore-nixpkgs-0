From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azpainter: 3.0.12 -> 3.0.13
Date: Sat, 21 Nov 2026 12:43:59 +0000
Message-ID: <591271.patch.6bac17ad657d@nixpkgs.nixlore.dev>
In-Reply-To: <591271@nixpkgs.nixlore.dev>
References: <591271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591271/commits/6bac17ad657d7d68c7ab1ac5f519c838f583df35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azpainter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index 132da25b120c..7b45c3223bc0 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "azpainter";
-  version = "3.0.12";
+  version = "3.0.13";
 
   src = fetchFromGitLab {
     owner = "azelpg";
     repo = "azpainter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cUq1UmS0k5eib0aJI1zOJbJRzErezfAAXOOIFrgUS6E=";
+    hash = "sha256-EDef26ssyqcP/NSrt1zQZWOO2qsXjPxBgf5Dti2veXQ=";
   };
 
   nativeBuildInputs = [
