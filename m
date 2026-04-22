From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veroroute: 2.39 -> 2.40
Date: Wed, 22 Apr 2026 00:34:34 +0000
Message-ID: <512227.patch.a0aa1482aca0@nixpkgs.nixlore.dev>
In-Reply-To: <512227@nixpkgs.nixlore.dev>
References: <512227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512227/commits/a0aa1482aca00ee547092792415f2689f32c4a3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veroroute/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
index 502cb79e1001..e0e7cd43024f 100644
--- a/pkgs/by-name/ve/veroroute/package.nix
+++ b/pkgs/by-name/ve/veroroute/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "veroroute";
-  version = "2.39";
+  version = "2.40";
 
   src = fetchurl {
     url = "mirror://sourceforge/veroroute/veroroute-${finalAttrs.version}.tar.gz";
-    hash = "sha256-+qX8NFkPkQGW29uQUEuetgW3muDP56lMJgrGCAo+5pc=";
+    hash = "sha256-4Wmvstjq0u8u5EFlvcGRb+UshZbtzAfRShQS2NFCllA=";
   };
 
   nativeBuildInputs = [
