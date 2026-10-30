From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: 3.50.5 -> 3.51.0
Date: Fri, 30 Oct 2026 18:37:19 +0000
Message-ID: <581073.patch.fdb68a6bd8c5@nixpkgs.nixlore.dev>
In-Reply-To: <581073@nixpkgs.nixlore.dev>
References: <581073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581073/commits/fdb68a6bd8c5483a4d21ebabbc6a351e04020896
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index 80aeb5c897bb..0a53560ff6e9 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "httrack";
-  version = "3.50.5";
+  version = "3.51.0";
 
   src = fetchurl {
     url = "https://github.com/xroche/httrack/releases/download/${finalAttrs.version}/httrack-${finalAttrs.version}.tar.gz";
-    hash = "sha256-SgF+gxEDXsAu4pR+FAIqXxKRyGx+Z+mO52LJSG8Ns50=";
+    hash = "sha256-Hap+wBU+wW5r6oCcLYgpzt3w4G90Rx+gUo/78gJ19fE=";
   };
 
   buildInputs = [
