From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: 3.50.3 -> 3.50.5
Date: Wed, 16 Sep 2026 11:56:25 +0000
Message-ID: <563876.patch.8017368b02c5@nixpkgs.nixlore.dev>
In-Reply-To: <563876@nixpkgs.nixlore.dev>
References: <563876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563876/commits/8017368b02c551b45f3314ca7e276641f26ed411
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index 14333ffdaf45..80aeb5c897bb 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "httrack";
-  version = "3.50.3";
+  version = "3.50.5";
 
   src = fetchurl {
     url = "https://github.com/xroche/httrack/releases/download/${finalAttrs.version}/httrack-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ZE1OwOSK1ZbazX+AF7aNij8d/BQChLQStTCG59FmTp0=";
+    hash = "sha256-SgF+gxEDXsAu4pR+FAIqXxKRyGx+Z+mO52LJSG8Ns50=";
   };
 
   buildInputs = [
