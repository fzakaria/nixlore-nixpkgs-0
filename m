From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtools: 4.0.49 -> 4.0.50
Date: Sun, 01 Nov 2026 21:37:09 +0000
Message-ID: <581950.patch.4e68f6396de2@nixpkgs.nixlore.dev>
In-Reply-To: <581950@nixpkgs.nixlore.dev>
References: <581950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581950/commits/4e68f6396de2c8ed64b19b1bd57da45133970b1c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG:
> v4_0_50
> - Fix CVE-2026-118384
---
 pkgs/by-name/mt/mtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index e17bd27222b3..32d63fcc16a6 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mtools";
-  version = "4.0.49";
+  version = "4.0.50";
 
   src = fetchurl {
     url = "mirror://gnu/mtools/mtools-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-b+UZNYPW58Wdp15j1yNPdsCwfK8zsQOJT0b2aocf/J8=";
+    hash = "sha256-86WObPwmNLA8JARCVI47ABA2kjV6/Cjh5xBHRN1keLU=";
   };
 
   outputs = [
