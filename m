From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmidinet: 1.0.1 -> 1.0.2
Date: Thu, 04 Jun 2026 13:32:11 +0000
Message-ID: <527973.patch.b2650b265a2b@nixpkgs.nixlore.dev>
In-Reply-To: <527973@nixpkgs.nixlore.dev>
References: <527973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527973/commits/b2650b265a2beea3eafac07f11a985d69a6e5c6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmidinet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qm/qmidinet/package.nix b/pkgs/by-name/qm/qmidinet/package.nix
index 31e537b371ed..feab05dde416 100644
--- a/pkgs/by-name/qm/qmidinet/package.nix
+++ b/pkgs/by-name/qm/qmidinet/package.nix
@@ -10,12 +10,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.1";
+  version = "1.0.2";
   pname = "qmidinet";
 
   src = fetchurl {
     url = "mirror://sourceforge/qmidinet/qmidinet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-9V1KXK6LAYxM+kei14pof93hZQUDs7/ywRaSz6pwyyk=";
+    hash = "sha256-gBAaK32rabujVsCIOJcNZluaKpFz1KjICcRbKgvmXaQ=";
   };
 
   hardeningDisable = [ "format" ];
