From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scverse-misc: 0.1.6 -> 0.1.7
Date: Wed, 14 Oct 2026 12:54:20 +0000
Message-ID: <574001.patch.4376261c76b1@nixpkgs.nixlore.dev>
In-Reply-To: <574001@nixpkgs.nixlore.dev>
References: <574001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574001/commits/4376261c76b1e68882bfb1a3f3e45c5f64a6b8f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scverse-misc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scverse-misc/default.nix b/pkgs/development/python-modules/scverse-misc/default.nix
index c4d7d979221d..446e4fd2b6cf 100644
--- a/pkgs/development/python-modules/scverse-misc/default.nix
+++ b/pkgs/development/python-modules/scverse-misc/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scverse-misc";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "scverse-misc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-URoqbX2wONWz0WnRxawW3fLH8iiaIBPK1poEtzW5Go0=";
+    hash = "sha256-DCfVbR77J4FWuTVbol4pTu0/zIbDYcvQ4/f5lEYBdgg=";
   };
 
   build-system = [
