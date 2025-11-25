From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acsccid: 1.1.12 -> 1.1.13
Date: Tue, 25 Nov 2025 11:01:53 +0000
Message-ID: <464895.patch.eba1ec2a52a4@nixpkgs.nixlore.dev>
In-Reply-To: <464895@nixpkgs.nixlore.dev>
References: <464895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464895/commits/eba1ec2a52a43d4a78fcc87b7c672bc2effa9553
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 718427668b3aaf5dd3c1d7a278e7aff7ab56e8aa)
---
 pkgs/by-name/ac/acsccid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/acsccid/package.nix b/pkgs/by-name/ac/acsccid/package.nix
index bbf1d10e00ab..3fbb497e09a8 100644
--- a/pkgs/by-name/ac/acsccid/package.nix
+++ b/pkgs/by-name/ac/acsccid/package.nix
@@ -16,12 +16,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.1.12";
+  version = "1.1.13";
   pname = "acsccid";
 
   src = fetchurl {
     url = "mirror://sourceforge/acsccid/acsccid-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-KPYHWlSUpWjOL9hmbEifb0pRWZtE+8k5Dh3bSNPMxb0=";
+    sha256 = "sha256-ixmroQPsA8RIudG1YsgyL40v83zyHUy4sM9SLF84XJ8=";
   };
 
   nativeBuildInputs = [
