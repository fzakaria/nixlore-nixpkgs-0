From: "Benoit de Chezelles" <benoit.dechezelles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maccy: 2.3.0 -> 2.5.1
Date: Wed, 17 Sep 2025 15:20:39 +0000
Message-ID: <443774.patch.d7c094937704@nixpkgs.nixlore.dev>
In-Reply-To: <443774@nixpkgs.nixlore.dev>
References: <443774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443774/commits/d7c0949377042591d6ddfb04228d823b0a7fedac
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maccy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
index f651c2f9d4ce..fd838fd7795d 100644
--- a/pkgs/by-name/ma/maccy/package.nix
+++ b/pkgs/by-name/ma/maccy/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maccy";
-  version = "2.3.0";
+  version = "2.5.1";
 
   src = fetchurl {
     url = "https://github.com/p0deje/Maccy/releases/download/${finalAttrs.version}/Maccy.app.zip";
-    hash = "sha256-Prr0t3OvPWUnUQ3cTE3D+jj1ASKKmDvGZInKlT1WsJ0=";
+    hash = "sha256-pwMiCAS+1uEtEQv2e1UflxYuuh/qqYJbMcp2ZVvZBTA=";
   };
 
   dontUnpack = true;
