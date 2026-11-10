From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: 24.1.14 -> 24.1.15
Date: Tue, 10 Nov 2026 22:29:30 +0000
Message-ID: <586438.patch.56b86aec9d56@nixpkgs.nixlore.dev>
In-Reply-To: <586438@nixpkgs.nixlore.dev>
References: <586438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586438/commits/56b86aec9d56b282cb3ccb3754b7c2535d889f65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.x.org/archives/xorg-announce/2026-November/003761.html
(cherry picked from commit a8a00548d10a71dad60d3c080ccf83c5b0a94d62)
---
 pkgs/by-name/xw/xwayland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 6e601a598632..968ab5c1547a 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -56,11 +56,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwayland";
-  version = "24.1.14";
+  version = "24.1.15";
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/xwayland-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Tra5jWeCmaS5YTjYhjRbKUEwaVdgNF74RZYiWoIkB4o=";
+    hash = "sha256-cxG0vNoiz8GcuZaA6xw1z8HqiFmBMQY58EKf4pSMEi4=";
   };
 
   postPatch = ''
