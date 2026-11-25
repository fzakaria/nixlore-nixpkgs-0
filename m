From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shottr: 1.9.3b -> 1.10.0b
Date: Wed, 25 Nov 2026 16:57:22 +0000
Message-ID: <593163.patch.5f2b1109bdde@nixpkgs.nixlore.dev>
In-Reply-To: <593163@nixpkgs.nixlore.dev>
References: <593163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593163/commits/5f2b1109bdde2975ed6c40eef9109883952dbdc2
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shottr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shottr/package.nix b/pkgs/by-name/sh/shottr/package.nix
index 30b6cff269b5..55e918a6022e 100644
--- a/pkgs/by-name/sh/shottr/package.nix
+++ b/pkgs/by-name/sh/shottr/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shottr";
-  version = "1.9.3b";
+  version = "1.10.0b";
 
   src = fetchurl {
     url = "https://shottr.cc/dl/Shottr-${finalAttrs.version}.dmg";
-    hash = "sha256-nevrubkanf4sST3B9d3HiirSWtXrus/KYLeYXcFYIN4=";
+    hash = "sha256-IpS+k2koCW8yj64vglg8dlz1NSwotpQuq67Ry/YTabQ=";
   };
 
   nativeBuildInputs = [ undmg ];
