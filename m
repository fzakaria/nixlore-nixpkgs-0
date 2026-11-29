From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: 3.51.0 -> 3.52.0
Date: Sun, 29 Nov 2026 21:03:46 +0000
Message-ID: <595224.patch.de0855c2bf27@nixpkgs.nixlore.dev>
In-Reply-To: <595224@nixpkgs.nixlore.dev>
References: <595224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595224/commits/de0855c2bf271f01bcc79d9b2ade387f6706ccb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index 0a53560ff6e9..e7b4361a7e5a 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "httrack";
-  version = "3.51.0";
+  version = "3.52.0";
 
   src = fetchurl {
     url = "https://github.com/xroche/httrack/releases/download/${finalAttrs.version}/httrack-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Hap+wBU+wW5r6oCcLYgpzt3w4G90Rx+gUo/78gJ19fE=";
+    hash = "sha256-uIsoDFbeUg/w3E7e4sZ4vBrTp/2FOAIXVNeLlGnMtsI=";
   };
 
   buildInputs = [
