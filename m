From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocenaudio: 3.17.1 -> 3.19.4
Date: Wed, 24 Jun 2026 08:10:20 +0000
Message-ID: <534849.patch.9c32ab4633f4@nixpkgs.nixlore.dev>
In-Reply-To: <534849@nixpkgs.nixlore.dev>
References: <534849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534849/commits/9c32ab4633f4d26fd2d75a119c0f925cf28bd876
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index dec0a40edcce..af83211d9638 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocenaudio";
-  version = "3.17.1";
+  version = "3.19.4";
 
   src = fetchurl {
     name = "ocenaudio.deb";
     url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
-    hash = "sha256-PkIMw8h0LenAM+zmOM30YpOlpaAMbpsH6djMLHgkZOA=";
+    hash = "sha256-vT1NO86wbVOFVjz6RnhkR0gXw8sNT/dYHcasBVko1t4=";
   };
 
   autoPatchelfIgnoreMissingDeps = [
