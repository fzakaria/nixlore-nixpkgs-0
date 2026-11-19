From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qspeakers: 1.8.6 -> 1.8.7
Date: Thu, 19 Nov 2026 00:56:13 +0000
Message-ID: <590185.patch.990454b4c820@nixpkgs.nixlore.dev>
In-Reply-To: <590185@nixpkgs.nixlore.dev>
References: <590185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590185/commits/990454b4c82033b8cd802778cb9de348d0d69a5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qspeakers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qs/qspeakers/package.nix b/pkgs/by-name/qs/qspeakers/package.nix
index 0fad53a89f67..b05b99b2fc41 100644
--- a/pkgs/by-name/qs/qspeakers/package.nix
+++ b/pkgs/by-name/qs/qspeakers/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qspeakers";
-  version = "1.8.6";
+  version = "1.8.7";
 
   src = fetchFromGitHub {
     owner = "be1";
     repo = "qspeakers";
     tag = finalAttrs.version;
-    hash = "sha256-pGt0FIoxQsUE6zYruQc/4C+dAGUPie0d9+4vfqahyUg=";
+    hash = "sha256-8epI2psmXhG8oiXKV6S0F+6B8s5zV2wmL39d4say6+U=";
   };
 
   nativeBuildInputs = [
