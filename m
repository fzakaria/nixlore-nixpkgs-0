From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.nxp-pn5xx: 0.4-unstable-2025-02-08 -> 0-unstable-2026-07-16
Date: Fri, 17 Jul 2026 11:33:08 +0000
Message-ID: <542922.patch.fb4727357f34@nixpkgs.nixlore.dev>
In-Reply-To: <542922@nixpkgs.nixlore.dev>
References: <542922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542922/commits/fb4727357f34dd31618d96dd9fb499db41c80dee
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nxp-pn5xx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nxp-pn5xx/default.nix b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
index d2b2ae1bdbe0..db9eaf0111b8 100644
--- a/pkgs/os-specific/linux/nxp-pn5xx/default.nix
+++ b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nxp-pn5xx";
-  version = "0.4-unstable-2025-02-08-${kernel.version}";
+  version = "0-unstable-2026-07-16-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "jr64";
     repo = "nxp-pn5xx";
-    rev = "07411e0ce3445e7dcb970df1837f0ad74b7b0a7a";
-    hash = "sha256-jVkcvURFlihKW2vFvAaqzKdtexPXywRa2LkPkIhmdeU=";
+    rev = "6ebc3ce2000dc0ba82bd2f47eb01e69b8ba2dbd0";
+    hash = "sha256-rll9NyWZaHFTUIR/jnzZtO3D0Za/i1O+qT6fyvKcYTc=";
   };
 
   nativeBuildInputs = [ udevCheckHook ] ++ kernel.moduleBuildDependencies;
